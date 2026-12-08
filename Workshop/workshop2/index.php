<?php
  require_once __DIR__ . '/function.php';

  $featuredCourses = [
    [
      "title" => "Web Development",
      "description" => "Learn HTML, CSS and JavaScript to build modern websites.",
      "image" => "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpN0w_T4AJJ8Q4UrgdE04wor8NudAVWIsjHM09fPiu0R6B920n4AtDlLMZ&s=10%20",
      "alt" => "Laptop showing web development code",
      "category" => ["Level" => "Beginner", "Length" => "6 weeks"]
    ],
    [
      "title" => "Database Systems",
      "description" => "Understand SQL, relational design and data management.",
      "image" => "https://images.icon-icons.com/1502/PNG/512/officedatabase_103574.png",
      "alt" => "Server racks representing databases",
      "category" => ["Level" => "Beginner", "Length" => "5 weeks"]
    ],
    [
      "title" => "Algorithms",
      "description" => "Master problem solving with sorting, searching and recursion.",
      "image" => "https://media.geeksforgeeks.org/wp-content/uploads/flowchart-3.jpg",
      "alt" => "Student solving algorithm problems on a whiteboard",
      "category" => ["Level" => "Intermediate", "Length" => "8 weeks"]
    ]
  ];

  $beginnerCourses = getCoursesByLevel($featuredCourses, "Beginner");
  $courseSummaries = getCourseSummaries($featuredCourses);
  $totalWeeks = getTotalWeeks($featuredCourses);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Studs | Student Learning Resource Platform</title>

  <link rel="stylesheet" href="style.css">
</head>
<body>

  <header class="site-header">
    <img src="DogtheDeveloper.jpg" alt="Studs logo" class="logo">
    <div>
      <h1>Studs</h1>
      <p>Your one-stop student learning resource platform</p>
    </div>
  </header>

  <nav class="main-nav">
    <ul>
      <li><a href="#courses">Courses</a></li>
      <li><a href="#materials">Study Materials</a></li>
      <li><a href="#multimedia">Multimedia</a></li>
      <li><a href="#announcements">Announcements</a></li>
      <li><a href="#footer">Contact</a></li>
    </ul>
  </nav>

  <div class="page-layout">

    <main>
      <section id="courses">
        <h2>Featured Courses</h2>
        <p>Explore our most popular courses designed to build your skills step by step.</p>
        <div class="card-grid">
          <?php foreach ($featuredCourses as $course): ?>
          <article class="card">
            <img src="<?= $course["image"] ?>" alt="<?= $course["alt"] ?>">
            <h3><?= $course["title"] ?></h3>
            <p><?= $course["description"] ?></p>
            <span><?= $course["category"]["Level"] ?> | <?= $course["category"]["Length"] ?></span><br>
            <a href="#">View course</a>
          </article>
          <?php endforeach; ?>
        </div>

        <h2>Beginner Courses</h2>
        <div class="card-grid">
          <?php foreach ($beginnerCourses as $course): ?>
          <article class="card">
            <img src="<?= $course["image"] ?>" alt="<?= $course["alt"] ?>">
            <h3><?= $course["title"] ?></h3>
            <p><?= $course["description"] ?></p>
            <span><?= $course["category"]["Level"] ?> | <?= $course["category"]["Length"] ?></span><br>
            <a href="#">View course</a>
          </article>
          <?php endforeach; ?>
        </div>

        <h2>Course at a glance</h2>
        <ul>
          <?php foreach ($courseSummaries as $summary): ?>
          <li><?= $summary ?></li>
          <?php endforeach; ?>
        </ul>
        <p>Total study time: <?= formatDuration($totalWeeks) ?></p>
      </section>

      <section id="materials">
        <h2>Study Materials</h2>
        <article>
          <h3>Learning Resources</h3>
          <p>Download notes, slides and practice exercises for each module.</p>
          <ul>
            <li><a href="#">HTML &amp; CSS cheat sheet</a></li>
            <li><a href="#">SQL practice questions</a></li>
            <li><a href="#">Past exam papers</a></li>
            <li><a href="#">Recommended reading list</a></li>
          </ul>
        </article>
        <article>
          <h3>Study Tips</h3>
          <ol>
            <li>Set a weekly study schedule.</li>
            <li>Practice coding every day.</li>
            <li>Review notes after each class.</li>
          </ol>
        </article>
      </section>

      <section id="multimedia">
        <h2>Multimedia Resources</h2>
        <figure>
          <img src="https://picsum.photos/seed/library/600/300" alt="Students studying together in a library">
          <figcaption>Figure 1: Group study sessions improve understanding and retention.</figcaption>
        </figure>

        <h3>Video Lecture</h3>
        <video controls width="100%">
          <source src="video.mp4" type="video/mp4">
          Your browser does not support the video element.
        </video>

        <h3>Audio Lesson</h3>
        <audio controls>
          <source src="Audiohushushus.mp3" type="audio/mpeg">
          Your browser does not support the audio element.
        </audio>
      </section>
    </main>

    <aside>
      <section id="announcements">
        <h2>Announcements</h2>
        <article>
          <h3>Midterm Exams</h3>
          <p>Midterm exams begin next month. Check the timetable.</p>
        </article>
        <article>
          <h3>New Workshop</h3>
          <p>Join the Full Stack workshop this Friday.</p>
        </article>
      </section>
      <section>
        <h2>Quick Links</h2>
        <ul>
          <li><a href="#">Student portal</a></li>
          <li><a href="#">Library</a></li>
          <li><a href="#">Help desk</a></li>
        </ul>
      </section>
    </aside>

  </div>

  <footer id="footer" class="site-footer">
    <div>
      <h3>Studs</h3>
      <p>Supporting students in their learning journey.</p>
    </div>
    <div>
      <h3>Contact</h3>
      <p>Email: support@Studs.edu</p>
      <p>Phone: 0000000000</p>
    </div>
    <div>
      <h3>Links</h3>
      <p><a href="#courses">Courses</a></p>
      <p><a href="#materials">Materials</a></p>
    </div>
    <p class="copyright">&copy; 2026 Studs. All rights reserved.</p>
  </footer>

</body>
</html>