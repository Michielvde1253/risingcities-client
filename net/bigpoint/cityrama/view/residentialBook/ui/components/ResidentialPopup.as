package net.bigpoint.cityrama.view.residentialBook.ui.components
{
   import mx.collections.ArrayCollection;
   import mx.core.IFlexModuleFactory;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.util.RandomUtilities;
   
   public class ResidentialPopup extends PaperPopupWindow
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
      
      private var _residentialTabData:ArrayCollection;
      
      private var _tabsDirty:Boolean;
      
      public function ResidentialPopup()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr57);
         }
         this.styleName = "residential";
         if(_loc1_ || _loc1_)
         {
            addr57:
            this.showBackButton = false;
            if(!(_loc2_ && Boolean(this)))
            {
               this.width = 775;
               if(_loc2_)
               {
               }
               §§goto(addr75);
            }
            this.height = 440;
            §§goto(addr75);
         }
         addr75:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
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
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.commitProperties();
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr65);
         }
         §§push(Boolean(this._residentialTabData));
         if(_loc1_ || _loc1_)
         {
            if(§§pop())
            {
               if(_loc1_)
               {
                  §§pop();
                  if(_loc1_ || Boolean(this))
                  {
                     addr65:
                     §§goto(addr70);
                  }
                  §§goto(addr73);
               }
            }
            addr70:
            §§push(this._tabsDirty);
            if(!_loc2_)
            {
               addr69:
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(!_loc2_)
               {
                  addr73:
                  this._tabsDirty = false;
                  if(!(_loc2_ && _loc2_))
                  {
                     tabData = this._residentialTabData;
                  }
               }
            }
            return;
         }
         §§goto(addr69);
      }
      
      public function set residentialTabData(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._residentialTabData))
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._residentialTabData = param1;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr47);
         }
         this._tabsDirty = true;
         if(_loc2_)
         {
            invalidateProperties();
         }
         addr47:
      }
   }
}

