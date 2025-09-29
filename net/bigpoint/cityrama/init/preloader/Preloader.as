package net.bigpoint.cityrama.init.preloader
{
   import net.bigpoint.util.StatInfoLayer;
   
   public class Preloader extends PreloaderContainer
   {
      public function Preloader()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      override protected function onFrameSuspension() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(!preloaderDisplay)
            {
               if(_loc2_)
               {
               }
               §§goto(addr48);
            }
            §§goto(addr35);
         }
         this.createChildren();
         if(_loc1_ || _loc1_)
         {
            addr35:
            setInitProgress(75,100);
            if(!(_loc2_ && _loc1_))
            {
               addr46:
               this.initiaizeFramework();
            }
            addr48:
            return;
         }
         §§goto(addr46);
      }
      
      protected function initiaizeFramework() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            StatInfoLayer.instance.executeStep(StatInfoLayer.STEN_GAMECLIENTLOADS);
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr29);
         }
         _customSystemManager.resumeNextFrame();
         addr29:
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(!preloaderDisplay)
            {
               if(_loc1_ || _loc1_)
               {
                  preloaderDisplay = new PreloaderView();
                  if(_loc1_)
                  {
                     preloaderDisplay.x = 0;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               addr59:
               addChild(preloaderDisplay);
            }
            §§goto(addr62);
         }
         preloaderDisplay.y = 0;
         if(!_loc2_)
         {
            §§goto(addr59);
         }
         addr62:
      }
   }
}

