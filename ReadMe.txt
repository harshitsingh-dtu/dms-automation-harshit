This Automation Framework consists DNM & ODC scripts and will help you to run your scripts on different environments.
Below are the minimum requirements to make this framework up & running:

1) IDE should be installed along with the dependencies.
2) After successfull installation, maven lifecycle  and configurations will be available.
3) Update the tag in "UserManagementRunner.java" under "tags":
    E.g.  tags = "@addyouTagHere"
4) To Run TestCases, run the following lifecycle configurations of maven in the order mentioned:
    a) clean
    b) compile
    c) verify
5) Firstly, run the scripts with Tag @MR followed by @PRF because the scripts with @MR tag are creating data for some scripts in @PRF.

Note:
1) In Order to run on specific environment add the following in the vm arguments of the configuration:
    E.g. -Denvironment=qa
2) "maven verify" will run the Testcases & will generate the index.html report.
