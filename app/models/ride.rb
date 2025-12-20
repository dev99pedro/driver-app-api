class Ride < ApplicationRecord
    RIDE_STATUS = %w[peding in_progress completed canceled]
    validates :status, inclusion: {in: RIDE_STATUS}
    
    belongs_to :client, class_name: "User"
    # se usa o classname quando nao existe um model para o :clientuser
    # entao falamos de qual modelo é essa associação
    belongs_to :driver, class_name: "User"

    def accept(current_user)
        unless current_user.role == "driver"
            return errors.add(:base, "Apenas motoristas podem aceitar a corrida")
        end
        unless self.status == "peding"
            return errors.add(:base, "A corrida nao esta disponivel para ser aceita")
        end
        update(status: "in_progress")
    end


    def completed(current_user) 
        unless current_user.role == "driver"
            return errors.add(:base, "Apenas motoristas podem finalizar a corrida")
        end

        unless self.status == "in_progess"
            return errors.add(:base, "A corrida nao esta em andamento")
        end

        return update(status: "completed")
    end
    

    def canceled
        unless self.status.in?(["in_progress", "pending"])
            errors.add(:base, "A corrida precisa estar em andamento ou pendente para ser cancelada")
            return false
        end

        return update(status: "canceled")
        
    end




end
