-- FILE: lua/so/init.lua
-- PURPOSE: Plugin subsystem entry point
-- NOTE: Package installation must happen before plugin setup calls.
-- See CUSTOM_RULES_GUIDE.md for the formatting/linting workflow.

require("so.packages")
require("so.plugins")
require("so.windows")
