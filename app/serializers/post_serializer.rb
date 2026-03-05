class PostSerializer < ActiveModel::Serializer
  attributes :id, :title, :content, :slug, :status
end
