package net.bigpoint.cityrama.view.cityTreasury.ui.components
{
   import mx.core.IFlexModuleFactory;
   
   public class CityTreasuryTabView extends CityTreasuryTabContent
   {
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function CityTreasuryTabView()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || Boolean(this))
               {
               }
               addr45:
               this.percentHeight = 100;
            }
            this.percentWidth = 100;
            if(_loc1_)
            {
               §§goto(addr45);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
   }
}

