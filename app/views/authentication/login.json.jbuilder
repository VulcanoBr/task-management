json.token @token
json.projects @user.projects, :id, :name

json.user do
  json.id @user.id
  json.email @user.email
end
