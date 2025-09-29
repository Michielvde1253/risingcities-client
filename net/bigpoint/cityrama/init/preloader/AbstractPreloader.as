package net.bigpoint.cityrama.init.preloader
{
   import flash.display.Sprite;
   import flash.events.IEventDispatcher;
   import mx.preloaders.SparkDownloadProgressBar;
   import net.bigpoint.cityrama.init.ISystemManager;
   import net.bigpoint.cityrama.init.event.SystemManagerEvent;
   
   public class AbstractPreloader extends SparkDownloadProgressBar
   {
      protected var _customSystemManager:ISystemManager;
      
      public function AbstractPreloader()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      override public function set preloader(param1:Sprite) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.preloader = param1;
            if(!_loc3_)
            {
               param1.addEventListener(SystemManagerEvent.FRAME_SUSPENDED,this.handleFrameSuspension);
            }
         }
      }
      
      protected function onFrameSuspension() : void
      {
      }
      
      protected function resumeInitialization() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._customSystemManager.resumeNextFrame();
         }
      }
      
      protected function handleFrameSuspension(param1:SystemManagerEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            (param1.target as IEventDispatcher).removeEventListener(SystemManagerEvent.FRAME_SUSPENDED,this.handleFrameSuspension);
            if(!_loc2_)
            {
               this._customSystemManager = param1.manager;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr52);
            }
         }
         this.onFrameSuspension();
         addr52:
      }
   }
}

