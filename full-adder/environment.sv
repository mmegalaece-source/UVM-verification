class fa_env extends uvm_env;
    `uvm_component_utils(fa_env)
    fa_agent agent;
    fa_scoreboard sb;
    fa_coverage cov;

    function new(string name = "fa_env",uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent = fa_agent::type_id::create("agent", this);
        sb = fa_scoreboard::type_id::create("sb", this);
        cov = fa_coverage::type_id::create("cov", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agent.mon.mon_ap.connect(sb.sb_ap);
        agent.mon.mon_ap.connect(cov.analysis_export);
    endfunction

endclass
