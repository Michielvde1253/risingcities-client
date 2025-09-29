package net.bigpoint.cityrama.view.cityTreasury.ui.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import mx.collections.ArrayCollection;
   import mx.core.IFlexModuleFactory;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.util.RandomUtilities;
   
   public class CityTreasuryLayer extends PaperPopupWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _treasuryTabData:ArrayCollection;
      
      private var _tabsDirty:Boolean;
      
      public function CityTreasuryLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.styleName = "cityTreasury";
                  if(_loc1_ && _loc1_)
                  {
                  }
               }
               this.showBackButton = false;
               if(_loc1_ && _loc1_)
               {
               }
               §§goto(addr93);
            }
            addr88:
            this.addEventListener("addedToStage",this.___CityTreasuryLayer_PaperPopupWindow1_addedToStage);
            §§goto(addr93);
         }
         this.width = 775;
         if(_loc2_ || Boolean(this))
         {
            this.height = 440;
            if(_loc2_ || _loc1_)
            {
            }
            addr93:
            return;
         }
         §§goto(addr88);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               §§goto(addr43);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function addedToStageHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            TweenMax.to(this,1,{"glowFilter":{
               "color":14140033,
               "alpha":1,
               "blurX":32,
               "blurY":32,
               "strength":1.8
            }});
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.commitProperties();
            if(_loc1_ && _loc2_)
            {
            }
            addr74:
            this._tabsDirty = false;
            if(_loc2_ || _loc1_)
            {
               tabData = this._treasuryTabData;
            }
            §§goto(addr88);
         }
         §§push(Boolean(this._treasuryTabData));
         if(_loc2_ || Boolean(this))
         {
            if(§§pop())
            {
               if(_loc2_)
               {
                  §§pop();
                  if(_loc2_)
                  {
                     §§push(this._tabsDirty);
                     if(_loc1_ && _loc1_)
                     {
                     }
                  }
                  addr88:
                  return;
               }
            }
            addr71:
            if(§§pop())
            {
               if(_loc2_)
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr74);
         }
         §§goto(addr71);
         §§push(§§pop());
      }
      
      public function set treasuryTabData(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._treasuryTabData))
            {
               if(_loc2_ || _loc2_)
               {
                  this._treasuryTabData = param1;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr62:
                  invalidateProperties();
               }
            }
            §§goto(addr64);
         }
         this._tabsDirty = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr62);
         }
         addr64:
      }
      
      public function ___CityTreasuryLayer_PaperPopupWindow1_addedToStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.addedToStageHandler(param1);
         }
      }
   }
}

