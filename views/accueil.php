<?php include __DIR__ . '/layouts/header.php'; ?>

<?php include __DIR__ . '/layouts/menu.php'; ?>

<main class="contenu">
    <section class="bienvenue">
        <h1>Bienvenue</h1>

        <p>
            Application de gestion d'une coopérative
            de livraison à moto à Antananarivo.
        </p>
    </section>

    <section class="connexion">
        <h2>État de la connexion</h2>

        <?php if ($connexionOk): ?>
            <p class="succes">
                <?= htmlspecialchars($message) ?>
            </p>
        <?php else: ?>
            <p class="erreur">
                <?= htmlspecialchars($message) ?>
            </p>
        <?php endif; ?>
    </section>
</main>

<?php include __DIR__ . '/layouts/footer.php'; ?>