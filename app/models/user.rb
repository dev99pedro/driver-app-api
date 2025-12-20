class User < ApplicationRecord

has_many :client_rides, class_name: "Ride", foreign_key: "client_id"
has_many :driver_rides, class_name: "Ride", foreign_key: "driver_id"

has_secure_password
# com isso aqui, rails vai gerar um password sozinho e vai colocar na
# coluna que tu criou la chamada password_digest(precisa ser esse nome p funcionar)
before_validation :normalize_phone
# antes de salvar o telefone, ativa o metodo
CORES = %w[passeger driver]
validates :role, presence: true, inclusion: {in: CORES}
validates :name, presence: true
validates :email, presence: true, uniqueness: true, format: {with: URI::MailTo::EMAIL_REGEXP, message: "email its not valid"}
validates :phone, presence: true, uniqueness: true,  format: { with: /\A\d{10,11}\z/, message: "deve ter 10 ou 11 dígitos" }
# format aqui diz que só aceita numeros, no minimo 10 e maximo 11.
validates :rating_passager_note, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true

def normalize_phone
    self.phone = phone.gsub(/\D/, "") if phone.present?
    # tira todos os espaços parentes e traços
end

end
