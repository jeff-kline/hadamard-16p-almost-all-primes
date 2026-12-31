# Release metadata checks for the version change

At 7636f7f the historical ADMISSION.md line 7 is spliced mid-version (“05:27 UTC.0 after full review. The repository is private to the author.”). Please fix or replace in the v1 record.

More importantly, audit/README.md still describes tools/build_body.sh as regenerating the current manuscript. The script overwrites paper/body.tex with pre-v1 content. Please make the historical scope clear, e.g. “For v1.0.0 use paper/body.tex directly. The conversion tools describe v0.9.0 only and should be run only in a separate checkout of that tag.” Retiring the conversion script from main would also solve this. No mathematical issue.
