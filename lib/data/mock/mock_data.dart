import 'package:driving_school_student_demo/models/attendance_record.dart';
import 'package:driving_school_student_demo/models/course.dart';
import 'package:driving_school_student_demo/models/exam_readiness.dart';
import 'package:driving_school_student_demo/models/lesson.dart';
import 'package:driving_school_student_demo/models/notification_item.dart';
import 'package:driving_school_student_demo/models/practice_progress.dart';
import 'package:driving_school_student_demo/models/schedule_item.dart';
import 'package:driving_school_student_demo/models/student.dart';

class MockData {
  const MockData._();

  static final Student student = Student.fromJson(const {
    'id': 'student_01',
    'name': 'Б. Номин-Эрдэнэ',
    'phone': '9911 2233',
    'registrationNumber': 'УБ99112233',
    'courseName': 'B ангилал - Стандарт багц',
    'avatarLabel': 'БН',
  });

  static final Course course = Course.fromJson(const {
    'name': 'B ангилал - Хотын жолоодлого',
    'packageType': 'Стандарт багц',
    'instructorName': 'Багш Д. Тэмүүжин',
    'startDate': '2026.03.10',
    'endDate': '2026.05.20',
    'totalLessonCount': 24,
    'status': 'Явагдаж байна',
    'paymentSummary': '80% төлөгдсөн',
  });

  static final List<Lesson> lessons = [
    Lesson.fromJson(const {
      'id': 'lesson_1',
      'title': 'Замын тэмдгийн үндэс',
      'category': 'Онол',
      'durationMinutes': 24,
      'status': 'completed',
      'description': 'Анхааруулах, хориглох, заах тэмдгийн утга ба зам дээр хэрэглэх жишээ.',
      'keyTopics': ['Анхааруулах тэмдэг', 'Хориглох тэмдэг', 'Заах тэмдэг'],
      'notes': 'Шалгалт дээр тэмдэг, тэмдэглэгээтэй холбоотой асуулт түгээмэл ордог.',
    }),
    Lesson.fromJson(const {
      'id': 'lesson_2',
      'title': 'Замын хөдөлгөөний дүрэм',
      'category': 'Онол',
      'durationMinutes': 31,
      'status': 'inProgress',
      'description': 'Уулзвар, эгнээ солих, хурдны дэглэмийн үндсэн дүрэм.',
      'keyTopics': ['Эрх олголт', 'Уулзвар нэвтрэх', 'Хурдны дэглэм'],
      'notes': 'Видео жишээг анхаарч үзвэл бодит нөхцөл ойлгоход тусална.',
    }),
    Lesson.fromJson(const {
      'id': 'lesson_3',
      'title': 'Аюулгүй жолоодлогын суурь',
      'category': 'Аюулгүй байдал',
      'durationMinutes': 18,
      'status': 'notStarted',
      'description': 'Суудлын байрлал, толь тохируулах, хамгаалах бүс хэрэглэх суурь ойлголт.',
      'keyTopics': ['Суудлын байрлал', 'Толь тохируулга', 'Ослын эрсдэл бууруулах'],
      'notes': 'Практик хичээлд гарахын өмнө заавал үзэхийг зөвлөж байна.',
    }),
    Lesson.fromJson(const {
      'id': 'lesson_4',
      'title': 'Хот доторх маневр',
      'category': 'Практик бэлтгэл',
      'durationMinutes': 27,
      'status': 'notStarted',
      'description': 'Эргэлт, зогсоол, түгжрэлтэй орчин дахь шийдвэр гаргалтын үндэс.',
      'keyTopics': ['Зүүн эргэлт', 'Зогсоол эзлэх', 'Урсгал унших'],
      'notes': 'Энэ хичээл нь практик ур чадварын үнэлгээнд шууд нөлөөлнө.',
    }),
  ];

  static final List<ScheduleItem> schedules = [
    ScheduleItem.fromJson(const {
      'date': '03 сарын 28',
      'time': '09:30 - 11:00',
      'teacher': 'Д. Тэмүүжин',
      'vehicle': 'Toyota Prius 30',
      'location': 'БЗД салбарын талбай',
      'status': 'upcoming',
    }),
    ScheduleItem.fromJson(const {
      'date': '03 сарын 30',
      'time': '14:00 - 15:30',
      'teacher': 'Д. Тэмүүжин',
      'vehicle': 'Toyota Prius 20',
      'location': 'ХУД хотын маршрут',
      'status': 'upcoming',
    }),
    ScheduleItem.fromJson(const {
      'date': '03 сарын 24',
      'time': '10:00 - 11:30',
      'teacher': 'Д. Тэмүүжин',
      'vehicle': 'Toyota Prius 30',
      'location': 'Сонгино талбай',
      'status': 'completed',
    }),
    ScheduleItem.fromJson(const {
      'date': '03 сарын 22',
      'time': '16:00 - 17:30',
      'teacher': 'Д. Тэмүүжин',
      'vehicle': 'Toyota Corolla',
      'location': 'Баянзүрх маршрутын хичээл',
      'status': 'cancelled',
    }),
  ];

  static final List<AttendanceRecord> attendance = [
    AttendanceRecord.fromJson(const {
      'date': '2026.03.24',
      'lessonType': 'Практик',
      'teacher': 'Д. Тэмүүжин',
      'status': 'present',
    }),
    AttendanceRecord.fromJson(const {
      'date': '2026.03.21',
      'lessonType': 'Онол',
      'teacher': 'Н. Энхчимэг',
      'status': 'late',
    }),
    AttendanceRecord.fromJson(const {
      'date': '2026.03.19',
      'lessonType': 'Онол',
      'teacher': 'Н. Энхчимэг',
      'status': 'present',
    }),
    AttendanceRecord.fromJson(const {
      'date': '2026.03.16',
      'lessonType': 'Практик',
      'teacher': 'Д. Тэмүүжин',
      'status': 'absent',
    }),
  ];

  static final PracticeProgress progress = PracticeProgress.fromJson(const {
    'completedHours': 14,
    'totalHours': 20,
    'theoryCompletion': 68,
    'attendanceRate': 89,
    'skills': [
      {'title': 'Тээврийн хэрэгсэл асаах', 'progress': 0.95},
      {'title': 'Зогсоолд байрлуулах', 'progress': 0.72},
      {'title': 'Эргэлт хийх', 'progress': 0.81},
      {'title': 'Замын дүрэм мөрдөх', 'progress': 0.78},
      {'title': 'Зам дээрх итгэлтэй байдал', 'progress': 0.66},
      {'title': 'Аюулгүй байдлын мэдрэмж', 'progress': 0.84},
    ],
    'teacherNotes': 'Хотын түгжрэлтэй үед зай барих, зүүн эргэлтийн үеийн шийдвэр гаргалтыг дахин давтах шаардлагатай.',
  });

  static final List<NotificationItem> notifications = [
    NotificationItem.fromJson(const {
      'title': 'Маргаашийн жолоодлогын сануулга',
      'message': '03 сарын 28-ны 09:30 цагийн практик хичээлд бэлэн байна уу.',
      'date': 'Өнөөдөр',
      'type': 'reminder',
    }),
    NotificationItem.fromJson(const {
      'title': 'Шинэ онолын хичээл нэмэгдлээ',
      'message': '“Аюулгүй жолоодлогын суурь” хичээлийг энэ долоо хоногт үзэхийг зөвлөж байна.',
      'date': 'Өчигдөр',
      'type': 'theory',
    }),
    NotificationItem.fromJson(const {
      'title': 'Ирц шинэчлэгдлээ',
      'message': '2026.03.24-ний практик хичээлд амжилттай суусан байна.',
      'date': '03/24',
      'type': 'attendance',
    }),
    NotificationItem.fromJson(const {
      'title': 'Шалгалтын бэлэн байдал ахисан',
      'message': 'Таны онолын бэлэн байдал 82%-д хүрлээ. Дахин 2 хичээл дуусгахад хангалттай.',
      'date': '03/23',
      'type': 'exam',
    }),
  ];

  static final ExamReadiness examReadiness = ExamReadiness.fromJson(const {
    'overallStatus': 'Бараг бэлэн',
    'theoryReadiness': 82,
    'practicalReadiness': 74,
    'teacherRecommendation': 'Онолын тестээ тогтмол давтаж, хотын маршрутын 2 нэмэлт гараа хийвэл шалгалтад ороход тохиромжтой.',
    'weakAreas': ['Зүүн эргэлтийн шийдвэр гаргалт', 'Олон эгнээтэй зам дээрх байрлал'],
    'nextSteps': ['2 mock тест ажиллах', '1 хотын маршрут давтах', 'Ирцээ 90%-иас дээш барих'],
  });
}
