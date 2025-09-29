package net.bigpoint.cityrama.view.featuredEvent.components
{
   import mx.collections.ArrayCollection;
   import mx.core.IFlexModuleFactory;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.util.RandomUtilities;
   
   public class FeaturedEventLayer extends PaperPopupWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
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
      
      private var _tabs:ArrayCollection;
      
      private var _tabsIsDirty:Boolean;
      
      public function FeaturedEventLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.styleName = "featuredEvents";
                  if(!_loc1_)
                  {
                     this.showBackButton = false;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               addr63:
               this.height = 440;
            }
            this.width = 775;
            if(!_loc1_)
            {
               §§goto(addr63);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      public function set tabs(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(!RandomUtilities.isEqual(param1,this._tabs))
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr65);
         }
         this._tabs = param1;
         if(!(_loc2_ && _loc2_))
         {
            this._tabsIsDirty = true;
            if(_loc3_)
            {
            }
            §§goto(addr65);
         }
         invalidateProperties();
         addr65:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(this._tabsIsDirty);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                  }
                  addr65:
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr77);
               }
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§pop();
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(Boolean(this._tabs));
                     }
                     addr77:
                     return;
                  }
               }
               §§goto(addr65);
            }
            addr73:
            tabData = this._tabs;
            §§goto(addr65);
         }
         this._tabsIsDirty = false;
         if(_loc1_)
         {
            §§goto(addr73);
         }
         §§goto(addr65);
      }
   }
}

