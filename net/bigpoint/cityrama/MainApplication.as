package net.bigpoint.cityrama
{
   import flash.events.Event;
   import mx.core.ContainerCreationPolicy;
   import mx.core.mx_internal;
   import mx.preloaders.Preloader;
   import net.bigpoint.cityrama.init.PreloaderConstants;
   import net.bigpoint.cityrama.init.SystemManager;
   import net.bigpoint.cityrama.init.preloader.PreloaderView;
   import net.bigpoint.cityrama.view.application.ui.components.MainView;
   import net.bigpoint.util.StatInfoLayer;
   import spark.components.Application;
   
   use namespace mx_internal;
   
   public class MainApplication extends Application
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _skinParts = {
            "controlBarGroup":false,
            "contentGroup":false
         };
      }
      
      protected var _facade:ApplicationFacade;
      
      protected var _preloader:Preloader;
      
      public var preloaderView:PreloaderView;
      
      public var mainView:MainView;
      
      public function MainApplication()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr28);
         }
         creationPolicy = ContainerCreationPolicy.NONE;
         addr28:
      }
      
      override public function initialize() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SystemManager = SystemManager(systemManager);
         if(!_loc2_)
         {
            this._preloader = Preloader(_loc1_.mx_internal::preloader);
            if(_loc3_)
            {
               this._preloader.addEventListener(PreloaderConstants.FLEX_PRELOADING_COMPLETE,this.flexPreloadingCompleteHandler);
               if(_loc3_)
               {
               }
            }
            StatInfoLayer.instance.executeStep(StatInfoLayer.LOADER_STARTS);
            if(_loc3_ || Boolean(this))
            {
               this.mainView = new MainView();
               if(_loc3_)
               {
               }
               addr131:
               addElement(this.mainView);
            }
            §§goto(addr135);
         }
         §§push(this.mainView);
         if(_loc3_ || _loc3_)
         {
            §§push(0);
            if(_loc3_)
            {
               §§pop().top = §§pop();
               if(_loc3_)
               {
                  §§push(this.mainView);
                  if(_loc3_ || _loc2_)
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr128);
                  }
               }
               addr125:
               §§push(this.mainView);
            }
            §§pop().left = §§pop();
            if(!_loc2_)
            {
               §§push(this.mainView);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(0);
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§pop().right = §§pop();
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr125);
                     }
                  }
                  addr128:
                  §§pop().bottom = §§pop();
                  if(_loc3_)
                  {
                     §§goto(addr131);
                  }
                  §§goto(addr135);
               }
            }
            addr135:
            return;
         }
         §§goto(addr128);
         §§push(0);
      }
      
      public function finishInitializing() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      public function flexPreloadingCompleteHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._preloader.removeEventListener(PreloaderConstants.FLEX_PRELOADING_COMPLETE,this.flexPreloadingCompleteHandler);
            if(_loc3_)
            {
            }
            §§goto(addr56);
         }
         this.preloaderView = PreloaderView(param1.target);
         if(!(_loc3_ && _loc3_))
         {
            addr56:
            this._facade = ApplicationFacade.getInstance();
            if(_loc2_ || _loc2_)
            {
               addr67:
               this._facade.startup(this);
            }
            return;
         }
         §§goto(addr67);
      }
   }
}

