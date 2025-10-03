package com.college.complaint.service;

import com.college.complaint.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;

@Service
public class AuthService {

    private final InMemoryUserStore userStore;

    @Autowired
    public AuthService(InMemoryUserStore userStore) {
        this.userStore = userStore;
    }

    public Optional<User> authenticate(String username, String password) {
        final String uname = (username == null) ? null : username.trim();
        final String pwd = (password == null) ? null : password.trim();
        return userStore.findByUsername(uname)
                .filter(u -> u.getPassword() != null && u.getPassword().equals(pwd));
    }

    public Optional<User> registerStudent(String username, String password, String name, String studentId, String department) {
        if (username != null) username = username.trim();
        if (password != null) password = password.trim();
        if (name != null) name = name.trim();
        if (studentId != null) studentId = studentId.trim();
        if (department != null) department = department.trim();
        if (userStore.findByUsername(username).isPresent()) {
            return Optional.empty();
        }
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setRole("STUDENT");
        user.setName(name);
        user.setStudentId(studentId);
        user.setDepartment(department);
        return Optional.of(userStore.save(user));
    }

    public void ensureDefaultAdmin() {
        userStore.ensureDefaultAdmin();
    }
}

@Component
class InMemoryUserStore {
    private final Map<Long, User> idToUser = new ConcurrentHashMap<>();
    private final Map<String, Long> usernameToId = new ConcurrentHashMap<>();
    private final AtomicLong idSeq = new AtomicLong(1);

    public Optional<User> findByUsername(String username) {
        Long id = usernameToId.get(username.toLowerCase());
        if (id == null) return Optional.empty();
        return Optional.ofNullable(idToUser.get(id));
    }

    public User save(User user) {
        if (user.getId() == null) {
            user.setId(idSeq.getAndIncrement());
        }
        idToUser.put(user.getId(), user);
        usernameToId.put(user.getUsername().toLowerCase(), user.getId());
        return user;
    }

    public List<User> findAll() {
        return new ArrayList<>(idToUser.values());
    }

    public void ensureDefaultAdmin() {
        if (findByUsername("admin").isEmpty()) {
            User admin = new User();
            admin.setUsername("admin");
            admin.setPassword("admin");
            admin.setRole("ADMIN");
            save(admin);
        }
    }
}


