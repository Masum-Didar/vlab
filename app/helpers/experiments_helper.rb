module ExperimentsHelper
  def student_action_hint(action)
    config = action.config || {}

    case action.action_type
    when "label_match"
      "Match labels to the correct equipment."
    when "label_connect"
      label = config["label_name"].presence || "the label"
      equipment = Equipment.find_by(id: config["equipment_id"])&.name || "the correct equipment"
      "Connect #{label} with #{equipment}."
    when "equipment_connect"
      source = Equipment.find_by(id: config["source_equipment_id"])&.name || "source equipment"
      target = Equipment.find_by(id: config["target_equipment_id"])&.name || "target equipment"
      "Connect #{source} to #{target}."
    when "transfer"
      chemical = Chemical.find_by(id: config["chemical_id"])&.name || "the chemical"
      source = Container.find_by(id: config["source_container_id"])&.name || "source"
      target = Container.find_by(id: config["target_container_id"])&.name || "target"
      "Transfer #{chemical} from #{source} to #{target}."
    when "equipment_use"
      equipment = Equipment.find_by(id: config["equipment_id"])&.name || "the required equipment"
      "Use #{equipment}."
    when "gel_band_match"
      "Click on the gel to mark DNA band positions for each well."
    when "pipette_tip_attach"
      "Click to attach a fresh pipette tip."
    when "pipette_eject"
      "Click to eject the used pipette tip."
    when "voltage_set"
      target = config["target_voltage"].presence || "70"
      "Set the voltage to #{target}V using the arrow keys."
    when "quiz_input"
      config["question"].presence || "Answer the question."
    when "gel_prep"
      substep = config["substep"].presence || "preparation"
      "Perform gel preparation step: #{substep.humanize}."
    when "gel_run"
      "Start the electrophoresis run and observe band migration."
    end
  end

  def equipment_fallback_emoji(label_text)
    case label_text.to_s.downcase.strip
    when /casting tray|tray/
      "📥"
    when /comb/
      "🪮"
    when /chamber/
      "🔋"
    when /power supply|power/
      "⚡"
    when /pipette/
      "💉"
    when /uv transilluminator|uv/
      "💡"
    when /flask/
      "🧪"
    when /agarose container|agarose/
      "🫙"
    else
      "🔧"
    end
  end
end
