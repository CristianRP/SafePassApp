module FlashHelper
  def flash_class(type)
    case type
    when "notice" then "sucess"
    when "alert" then "danger"
    end
  end
end
