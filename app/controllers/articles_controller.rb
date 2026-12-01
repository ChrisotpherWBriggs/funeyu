class ArticlesController < ApplicationController

	before_action :set_article, only: [:show, :edit, :update, :destroy]

	def show
		
	end

	def index
	  @featured_article = Article.includes(:user).order(created_at: :desc, id: :desc).first

	  @recent_articles = Article.includes(:user)
	                            .order(created_at: :desc, id: :desc)

	  if @featured_article
	    @recent_articles = @recent_articles.where.not(
	      id: @featured_article.id
	    )
	  end

	  @recent_articles = @recent_articles.limit(5)
	end

	def new
		@article = Article.new
	end

	def create
		@article = Article.new(article_params)
		@article.user = User.first
		if @article.save
			flash[:notice] = "Article Created Successfully."
			redirect_to @article
		else
			render :new, status: :unprocessable_content
		end
	end

	def edit
	
	end

	def update

		if @article.update(article_params)
			flash[:notice] = "Article Updated Successfully."
			redirect_to @article
		else
			render :edit, status: :unprocessable_content
		end
	end

	
  def destroy

    @article.destroy
    redirect_to articles_path
  end

  private

	def set_article
  	@article = Article.find(params[:id])
	end

	def article_params
		params.require(:article).permit(:title, :description)
	end

	def serendipity
  article = Article.order(Arel.sql("RANDOM()")).first

	  if article
	    redirect_to article_path(article)
	  else
	    redirect_to articles_path,
	            alert: "The Repository is currently empty."
	  end
	end

end