package kg.inai.hackathon.config;

import kg.inai.hackathon.entity.*;
import kg.inai.hackathon.entity.enums.*;
import kg.inai.hackathon.repository.*;
import kg.inai.hackathon.service.HackathonService;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.time.temporal.ChronoUnit;

@Component
public class DataInitializer implements CommandLineRunner {

    private final UserRepository userRepository;
    private final UserRoleRepository userRoleRepository;
    private final HackathonRepository hackathonRepository;
    private final HackathonService hackathonService;
    private final TeamRepository teamRepository;
    private final TeamMemberRepository teamMemberRepository;
    private final SubmissionRepository submissionRepository;
    private final MentorAssignmentRepository mentorAssignmentRepository;
    private final MentorDecisionRepository mentorDecisionRepository;
    private final PasswordEncoder passwordEncoder;

    public DataInitializer(UserRepository userRepository,
                           UserRoleRepository userRoleRepository,
                           HackathonRepository hackathonRepository,
                           HackathonService hackathonService,
                           TeamRepository teamRepository,
                           TeamMemberRepository teamMemberRepository,
                           SubmissionRepository submissionRepository,
                           MentorAssignmentRepository mentorAssignmentRepository,
                           MentorDecisionRepository mentorDecisionRepository,
                           PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.userRoleRepository = userRoleRepository;
        this.hackathonRepository = hackathonRepository;
        this.hackathonService = hackathonService;
        this.teamRepository = teamRepository;
        this.teamMemberRepository = teamMemberRepository;
        this.submissionRepository = submissionRepository;
        this.mentorAssignmentRepository = mentorAssignmentRepository;
        this.mentorDecisionRepository = mentorDecisionRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    @Transactional
    public void run(String... args) {
        if (userRepository.existsByEmailIgnoreCase("admin@hackaton.kg")) return;

        User admin = createUser("Айбек Администраторов", "admin@hackaton.kg", "Admin123",
                EducationType.UNIVERSITY, "INAI.KG", "+996700000001");
        grant(admin, Role.USER, null, admin);
        grant(admin, Role.ADMIN, null, admin);

        User adminInai = createUser("Администратор ИНАИ", "admin@inai.kg", "admin123",
                EducationType.UNIVERSITY, "INAI.KG", "+996700000099");
        grant(adminInai, Role.USER, null, admin);
        grant(adminInai, Role.ADMIN, null, admin);

        User mentor1 = createUser("Бектур Менторов", "mentor1@hackaton.kg", "Mentor123",
                EducationType.UNIVERSITY, "INAI.KG", "+996700000002");
        User mentor2 = createUser("Алина Наставникова", "mentor2@hackaton.kg", "Mentor123",
                EducationType.UNIVERSITY, "АУЦА", "+996700000003");
        User mentor3 = createUser("Данияр Экспертов", "mentor3@hackaton.kg", "Mentor123",
                EducationType.UNIVERSITY, "КГТУ", "+996700000004");

        User jury1 = createUser("Тимур Жюриев", "jury1@hackaton.kg", "Jury123",
                EducationType.UNIVERSITY, "ПВТ КР", "+996700000005");
        User jury2 = createUser("Мадина Судьина", "jury2@hackaton.kg", "Jury123",
                EducationType.UNIVERSITY, "TechHub Bishkek", "+996700000006");

        User lead1 = createUser("Эрлан Тимлидов", "lead1@hackaton.kg", "User1234",
                EducationType.UNIVERSITY, "INAI.KG", "+996700111111");
        User lead2 = createUser("Айдана Кодова", "lead2@hackaton.kg", "User1234",
                EducationType.UNIVERSITY, "КГТУ им. И. Раззакова", "+996700222222");
        User lead3 = createUser("Санжар Проектов", "lead3@hackaton.kg", "User1234",
                EducationType.COLLEGE, "Колледж ИНАИ", "+996700333333");
        User lead4 = createUser("Камила Стартапова", "lead4@hackaton.kg", "User1234",
                EducationType.SCHOOL, "Школа-гимназия №61", "+996700444444");
        User user1 = createUser("Нурбек Участников", "user1@hackaton.kg", "User1234",
                EducationType.UNIVERSITY, "INAI.KG", "+996700555555");
        User user2 = createUser("Бермет Дизайнова", "user2@hackaton.kg", "User1234",
                EducationType.UNIVERSITY, "АУЦА", "+996700666666");

        for (User u : new User[]{mentor1, mentor2, mentor3, jury1, jury2, lead1, lead2, lead3, lead4, user1, user2}) {
            grant(u, Role.USER, null, admin);
        }

        Instant now = Instant.now();
        Hackathon h = new Hackathon();
        h.setTitle("INAI AI & FinTech Hackathon 2026");
        h.setShortDescription("Создайте прототип цифрового решения на базе ИИ или FinTech за 48 часов и защитите его перед экспертами индустрии.");
        h.setTaskText("Разработайте рабочий веб- или мобильный прототип, решающий актуальную задачу в сфере образования, финансов или городских сервисов.\n\nФормат сдачи: ссылка на демо-видео (до 3 минут), ссылка на презентацию и ссылка на репозиторий/проект.");
        h.setStatus(HackathonStatus.RUNNING);
        h.setRegStart(now.minus(2, ChronoUnit.DAYS));
        h.setRegDeadline(now.plus(3, ChronoUnit.DAYS));
        h.setSubmitDeadline(now.plus(5, ChronoUnit.DAYS));
        h.setMentorDeadline(now.plus(7, ChronoUnit.DAYS));
        h.setJuryStart(now.plus(8, ChronoUnit.DAYS));
        h.setJuryDeadline(now.plus(10, ChronoUnit.DAYS));
        h.setResultsDate(now.plus(11, ChronoUnit.DAYS));
        h.setMinTeamSize((short) 1);
        h.setMaxTeamSize((short) 5);
        h.setMentorsPerTeam((short) 1);
        h.setAutoStages(false);
        h.setJuryMode(JuryMode.ALL_EVALUATE_ALL);
        h.setCriteria(hackathonService.defaultCriteria(h));
        h = hackathonRepository.save(h);

        grant(mentor1, Role.MENTOR, h, admin);
        grant(mentor2, Role.MENTOR, h, admin);
        grant(mentor3, Role.MENTOR, h, admin);
        grant(jury1, Role.JURY, h, admin);
        grant(jury2, Role.JURY, h, admin);

        // Team 1: APPROVED (ready for Jury)
        Team t1 = createTeam(h, "NeuralKG", "NRKG01", lead1, TeamStatus.APPROVED);
        addMember(t1, user1);
        createSubmission(t1, lead1, "https://youtu.be/demo1", "https://docs.google.com/presentation/d/demo1", "https://github.com/inai/neuralkg");
        assignMentor(t1, mentor1, admin);
        MentorDecision md1 = new MentorDecision();
        md1.setTeam(t1);
        md1.setMentor(mentor1);
        md1.setDecision(Decision.PASS);
        md1.setComment("Отличный прототип, все ссылки открываются, презентация чёткая.");
        md1.setDecidedAt(now.minus(1, ChronoUnit.HOURS));
        mentorDecisionRepository.save(md1);

        // Team 2: IN_REVIEW (in Mentor 1 room)
        Team t2 = createTeam(h, "FinFlow", "FFLW02", lead2, TeamStatus.IN_REVIEW);
        addMember(t2, user2);
        createSubmission(t2, lead2, "https://youtu.be/demo2", "https://docs.google.com/presentation/d/demo2", "https://github.com/inai/finflow");
        assignMentor(t2, mentor1, admin);

        // Team 3: SUBMITTED (unassigned, ready for Admin A-8)
        Team t3 = createTeam(h, "EduBot", "EDUB03", lead3, TeamStatus.SUBMITTED);
        createSubmission(t3, lead3, "https://youtu.be/demo3", "https://docs.google.com/presentation/d/demo3", "https://github.com/inai/edubot");

        // Team 4: DRAFT (not submitted yet)
        createTeam(h, "GreenTech", "GRNT04", lead4, TeamStatus.DRAFT);

        // Past (FINISHED) hackathon with published results
        Hackathon past = new Hackathon();
        past.setTitle("INAI Smart City Hackathon 2025");
        past.setShortDescription("Проведённый городской хакатон по цифровым сервисам для Бишкека, транспорту и экологии.");
        past.setTaskText("Разработайте прототип решения для умного города: мониторинг транспорта, экологии или городских обращений.");
        past.setStatus(HackathonStatus.FINISHED);
        past.setRegStart(now.minus(60, ChronoUnit.DAYS));
        past.setRegDeadline(now.minus(50, ChronoUnit.DAYS));
        past.setSubmitDeadline(now.minus(45, ChronoUnit.DAYS));
        past.setMentorDeadline(now.minus(42, ChronoUnit.DAYS));
        past.setJuryStart(now.minus(41, ChronoUnit.DAYS));
        past.setJuryDeadline(now.minus(38, ChronoUnit.DAYS));
        past.setResultsDate(now.minus(37, ChronoUnit.DAYS));
        past.setMinTeamSize((short) 1);
        past.setMaxTeamSize((short) 5);
        past.setMentorsPerTeam((short) 1);
        past.setAutoStages(false);
        past.setResultsPublished(true);
        past.setJuryMode(JuryMode.ALL_EVALUATE_ALL);
        past.setCriteria(hackathonService.defaultCriteria(past));
        past = hackathonRepository.save(past);

        grant(mentor1, Role.MENTOR, past, admin);
        grant(jury1, Role.JURY, past, admin);

        Team p1 = createTeam(past, "BishkekAI", "BSHK01", user1, TeamStatus.WINNER);
        p1.setPrizePlace("1 место");
        teamRepository.save(p1);
        createSubmission(p1, user1, "https://youtu.be/past1", "https://docs.google.com/presentation/d/past1", "https://github.com/inai/bishkek-ai");

        Team p2 = createTeam(past, "EcoRoute", "ECOR02", user2, TeamStatus.WINNER);
        p2.setPrizePlace("2 место");
        teamRepository.save(p2);
        createSubmission(p2, user2, "https://youtu.be/past2", "https://docs.google.com/presentation/d/past2", "https://github.com/inai/ecoroute");

        // Upcoming (PUBLISHED) hackathon
        Hackathon upcoming = new Hackathon();
        upcoming.setTitle("INAI CyberSecurity & Cloud Cup 2027");
        upcoming.setShortDescription("Предстоящий хакатон по кибербезопасности, защите данных и облачным технологиям.");
        upcoming.setTaskText("Создайте инструмент анализа уязвимостей, защиты API или мониторинга облачной инфраструктуры.");
        upcoming.setStatus(HackathonStatus.PUBLISHED);
        upcoming.setRegStart(now.plus(10, ChronoUnit.DAYS));
        upcoming.setRegDeadline(now.plus(25, ChronoUnit.DAYS));
        upcoming.setSubmitDeadline(now.plus(30, ChronoUnit.DAYS));
        upcoming.setMentorDeadline(now.plus(32, ChronoUnit.DAYS));
        upcoming.setJuryStart(now.plus(33, ChronoUnit.DAYS));
        upcoming.setJuryDeadline(now.plus(36, ChronoUnit.DAYS));
        upcoming.setResultsDate(now.plus(37, ChronoUnit.DAYS));
        upcoming.setMinTeamSize((short) 1);
        upcoming.setMaxTeamSize((short) 5);
        upcoming.setMentorsPerTeam((short) 1);
        upcoming.setAutoStages(false);
        upcoming.setJuryMode(JuryMode.ALL_EVALUATE_ALL);
        upcoming.setCriteria(hackathonService.defaultCriteria(upcoming));
        upcoming = hackathonRepository.save(upcoming);

        grant(mentor1, Role.MENTOR, upcoming, admin);
        grant(jury1, Role.JURY, upcoming, admin);
    }

    private User createUser(String name, String email, String rawPass, EducationType eduType, String inst, String phone) {
        User u = new User();
        u.setFullName(name);
        u.setEmail(email);
        u.setPasswordHash(passwordEncoder.encode(rawPass));
        u.setEducationType(eduType);
        u.setInstitution(inst);
        if (eduType == EducationType.SCHOOL) {
            u.setGrade((short) 11);
        } else {
            u.setCourse((short) 2);
            u.setFaculty("Прикладная информатика");
        }
        u.setPhone(phone);
        u.setCreatedAt(Instant.now());
        return userRepository.save(u);
    }

    private void grant(User user, Role role, Hackathon h, User granter) {
        UserRole ur = new UserRole();
        ur.setUser(user);
        ur.setRole(role);
        ur.setHackathon(h);
        ur.setGrantedBy(granter.getId());
        ur.setGrantedAt(Instant.now());
        userRoleRepository.save(ur);
    }

    private Team createTeam(Hackathon h, String name, String code, User lead, TeamStatus status) {
        Team t = new Team();
        t.setHackathon(h);
        t.setName(name);
        t.setJoinCode(code);
        t.setTeamlead(lead);
        t.setStatus(status);
        t.setCreatedAt(Instant.now());
        t = teamRepository.save(t);
        addMember(t, lead);
        return t;
    }

    private void addMember(Team t, User u) {
        teamMemberRepository.save(new TeamMember(t, u));
    }

    private void createSubmission(Team t, User by, String video, String pres, String proj) {
        Submission s = new Submission();
        s.setTeam(t);
        s.setVersion((short) 1);
        s.setVideoUrl(video);
        s.setPresentationUrl(pres);
        s.setProjectUrl(proj);
        s.setSubmittedBy(by);
        s.setSubmittedAt(Instant.now());
        submissionRepository.save(s);
    }

    private void assignMentor(Team t, User mentor, User admin) {
        MentorAssignment ma = new MentorAssignment();
        ma.setTeam(t);
        ma.setMentor(mentor);
        ma.setAssignedBy(admin);
        ma.setAssignedAt(Instant.now());
        ma.setActive(true);
        mentorAssignmentRepository.save(ma);
    }
}
