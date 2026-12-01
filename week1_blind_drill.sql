DROP TABLE IF EXISTS memberships, projects, users;

CREATE TABLE users (
    user_id BIGINT GENERATED ALWAYS AS IDENTITY,
    bio TEXT,
    name TEXT NOT NULL,

    CONSTRAINT pk_users_user_id
    PRIMARY KEY (user_id)
);

CREATE TABLE projects (
    project_id BIGINT GENERATED ALWAYS AS IDENTITY,
    project_name TEXT NOT NULL,

    CONSTRAINT pk_projects_project_id
    PRIMARY KEY (project_id),

    CONSTRAINT ck_projects_project_name_not_empty
    CHECK (btrim(project_name) <> '')
);

CREATE TABLE memberships (
    membership_id BIGINT GENERATED ALWAYS AS IDENTITY,
    user_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    invited_by_user_id BIGINT,

    CONSTRAINT pk_memberships_membership_id
    PRIMARY KEY (membership_id),

    CONSTRAINT fk_memberships_user_id
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON DELETE RESTRICT,

    CONSTRAINT fk_memberships_project_id
    FOREIGN KEY (project_id)
    REFERENCES projects(project_id) 
    ON DELETE CASCADE,

    CONSTRAINT fk_memberships_invited_by_user_id
    FOREIGN KEY (invited_by_user_id)
    REFERENCES users(user_id)
    ON DELETE SET NULL,

    CONSTRAINT uq_memberships_user_id_project_id
    UNIQUE (user_id, project_id)
);

INSERT INTO users (bio, name) VALUES
    (NULL, 'Alice'),
    ('archived', 'Ryan'),
    ('I am 30', 'Sam');

INSERT INTO projects (project_name)
VALUES
    ('English'),
    ('Maths');

INSERT INTO memberships (user_id, project_id, invited_by_user_id)
VALUES 
    (1, 1, NULL),
    (3, 2, 1);

SELECT * FROM users
WHERE user_id NOT IN (SELECT invited_by_user_id FROM memberships);

SELECT * FROM users
WHERE NOT EXISTS(
    SELECT 1
    FROM memberships
    WHERE memberships.invited_by_user_id = users.user_id
);

SELECT * FROM users
WHERE users.bio IS DISTINCT FROM 'archived';

\dt 
\d+ memberships

