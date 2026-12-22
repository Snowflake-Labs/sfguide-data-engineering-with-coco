# Data Engineering with CoCo

![DE with CoCo](/images/coco_de_logo.png)

This repository contains the code for [the Data Engineering with CoCo Snowflake Guide](https://www.snowflake.com/en/developers/guides/data-engineering-with-coco/). Please start with that Guide.

## Sharing the CoCo Plugins

The project-level plugins live in `.cortex/plugins/` and are committed to this repo, so there is nothing to install separately:

- `coco-de-guide` — dbt model scaffolding, dbt review agent, and bash validation hook
- `warehouse-mgmt` — resource monitor setup, warehouse audit, warehouse resize, and cost review

To use them:

1. Get access to this GitHub repo (collaborator access, or a public repo).
2. Clone it and open the folder in CoCo Desktop:
   ```
   git clone https://github.com/wondisha/sfguide-data-engineering-with-coco.git
   ```
3. The plugins load from the project folder. Run a skill, for example `/warehouse-mgmt:resource-monitor-setup`, against your own Snowflake connection and role. Creating resource monitors requires `ACCOUNTADMIN`.

To update a plugin, change it on a `feature/<description>` branch, open a PR into `main`, and have teammates `git pull` after it merges.


## License
Copyright (c) Snowflake Inc. All rights reserved.
Licensed under the [Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0) license.
