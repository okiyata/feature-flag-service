CREATE TABLE flags(
                      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                      key VARCHAR(120) UNIQUE NOT NULL,
                      description TEXT,
                      enabled BOOLEAN NOT NULL DEFAULT true,
                      project_id VARCHAR(64) NOT NULL DEFAULT 'default',
                      env VARCHAR(32) NOT NULL DEFAULT 'dev',
                      created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
                      updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE variations(
                           id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                           flag_id UUID REFERENCES flags(id) ON DELETE CASCADE,
                           key VARCHAR(64) NOT NULL,
                           value_json JSONB NOT NULL,
                           is_default BOOLEAN NOT NULL DEFAULT false
);

CREATE TABLE rules(
                      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                      flag_id UUID REFERENCES flags(id) ON DELETE CASCADE,
                      priority INT NOT NULL,
                      clause_json JSONB NOT NULL,
                      rollout_percent INT
);

CREATE TABLE audits(
                       id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                       actor VARCHAR(120) NOT NULL,
                       action VARCHAR(64) NOT NULL,
                       resource VARCHAR(120) NOT NULL,
                       diff_json JSONB,
                       at TIMESTAMPTZ NOT NULL DEFAULT now()
);
