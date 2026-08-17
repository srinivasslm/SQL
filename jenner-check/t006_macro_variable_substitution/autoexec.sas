/* cap input rows for the captured run */
options obs=100;

/* the original script uses libname orion "/courses/.../mac1"; pointing at
   a SAS OnDemand course library. Jenner has no access to that path, so we
   redirect orion to a local WORK-backed library and populate it with mock
   tables in script.sas instead. */
libname orion (work);
