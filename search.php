<?php
declare(strict_types = 1);
require 'includes/database-connection.php';
require 'includes/functions.php';

$term  = filter_input(INPUT_GET, 'term');             // Kunin ang search term
$show  = filter_input(INPUT_GET, 'show', FILTER_VALIDATE_INT) ?? 3; // Bilang ng results
$from  = filter_input(INPUT_GET, 'from', FILTER_VALIDATE_INT) ?? 0; // Offset

$articles = [];                                       // Placeholder para sa results
$count    = 0;                                        // Total results count

if ($term) {                                          
   
    $sql = "SELECT COUNT(*) FROM article 
            WHERE (title LIKE :term OR summary LIKE :term OR content LIKE :term) 
            AND published = 1;";
    $count = pdo($pdo, $sql, ['term' => "%$term%"])->fetchColumn();

    if ($count > 0) {                                 
        $sql = "SELECT a.id, a.title, a.summary, a.category_id, a.member_id, 
                       c.name AS category,
                       CONCAT(m.forename, ' ', m.surname) AS author,
                       i.file AS image_file,
                       i.alt AS image_alt
                FROM article         AS a
                JOIN category        AS c ON a.category_id = c.id
                JOIN member          AS m ON a.member_id   = m.id
                LEFT JOIN image      AS i ON a.image_id    = i.id
                WHERE (a.title LIKE :term OR a.summary LIKE :term OR a.content LIKE :term)
                AND a.published = 1
                ORDER BY a.id DESC
                LIMIT :show OFFSET :from;";
        $articles = pdo($pdo, $sql, ['term' => "%$term%", 'show' => $show, 'from' => $from])->fetchAll();
    }
}

$sql = "SELECT id, name FROM category WHERE navigation = 1;";
$navigation  = pdo($pdo, $sql)->fetchAll();
$section     = '';
$title       = 'Search results for ' . $term;
$description = 'Search results for ' . $term . ' on Sports Hub';
?>

<?php include 'includes/header.php'; ?>
<main class="container" id="content">
    <section class="header">
        <form action="search.php" method="get" class="search-form">
            <label for="search">Search for sports news:</label>
            <input type="text" name="term" id="search" value="<?= html_escape($term) ?>">
            <input type="submit" value="Search">
        </form>
        <?php if ($term): ?>
            <p>Found <b><?= $count ?></b> results for <i><?= html_escape($term) ?></i></p>
        <?php endif; ?>
    </section>

    <section class="grid">
        <?php foreach ($articles as $article): ?>
        <article class="summary">
            <a href="article.php?id=<?= $article['id'] ?>">
                <img src="uploads/<?= html_escape($article['image_file'] ?? 'blank.png') ?>" 
                     alt="<?= html_escape($article['image_alt'] ?? 'Sports action') ?>">
                <h2><?= html_escape($article['title']) ?></h2>
                <p><?= html_escape($article['summary']) ?></p>
            </a>
            <p class="credit">
                Posted in <a href="category.php?id=<?= $article['category_id'] ?>">
                    <?= html_escape($article['category']) ?>
                </a> by 
                <a href="member.php?id=<?= $article['member_id'] ?>">
                    <?= html_escape($article['author']) ?>
                </a>
            </p>
        </article>
        <?php endforeach; ?>
    </section>
</main>
<?php include 'includes/footer.php'; ?>