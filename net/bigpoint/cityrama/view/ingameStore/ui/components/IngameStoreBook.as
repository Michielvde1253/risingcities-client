package net.bigpoint.cityrama.view.ingameStore.ui.components
{
   import mx.collections.ArrayCollection;
   import mx.core.IFlexModuleFactory;
   import net.bigpoint.cityrama.view.architectBook.ui.components.SideMenueArchitecture;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.util.RandomUtilities;
   
   public class IngameStoreBook extends PaperPopupWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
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
      
      private var _sideMenuComponent:SideMenueArchitecture;
      
      private var _ingameStoreTabData:ArrayCollection;
      
      private var _tabsDirty:Boolean;
      
      public function IngameStoreBook()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.styleName = "architect";
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr57);
         }
         this.showBackButton = false;
         if(_loc1_)
         {
            §§goto(addr57);
         }
         addr57:
         this.width = 775;
         if(_loc1_ || _loc1_)
         {
            this.height = 440;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr53);
            }
            this.__moduleFactoryInitialized = true;
            addr53:
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr61);
         }
         §§push(Boolean(this._ingameStoreTabData));
         if(_loc2_)
         {
            if(§§pop())
            {
               if(_loc2_)
               {
                  §§pop();
                  if(_loc2_ || Boolean(this))
                  {
                     addr61:
                     §§goto(addr66);
                  }
                  §§goto(addr79);
               }
            }
         }
         addr66:
         §§push(this._tabsDirty);
         if(!_loc1_)
         {
            §§push(§§pop());
         }
         if(§§pop())
         {
            if(!_loc1_)
            {
               this._tabsDirty = false;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            addr79:
            tabData = this._ingameStoreTabData;
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            super.partAdded(param1,param2);
            if(_loc4_)
            {
               if(param2 == this.sideMenu)
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     this._sideMenuComponent = new SideMenueArchitecture();
                     if(!(_loc3_ && Boolean(param2)))
                     {
                        §§push(this._sideMenuComponent);
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(100);
                           if(!_loc3_)
                           {
                              §§pop().percentWidth = §§pop();
                              if(_loc4_ || Boolean(this))
                              {
                              }
                           }
                           addr86:
                           §§pop().percentHeight = §§pop();
                           if(_loc4_)
                           {
                           }
                        }
                        addr85:
                        §§goto(addr86);
                        §§push(100);
                     }
                     this.sideMenu.addElement(this._sideMenuComponent);
                  }
               }
               return;
            }
         }
         §§goto(addr85);
         §§push(this._sideMenuComponent);
      }
      
      public function get sideMenuComponent() : SideMenueArchitecture
      {
         return this._sideMenuComponent;
      }
      
      public function set ingameStoreTabData(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(param1,this._ingameStoreTabData))
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr46:
               this._tabsDirty = true;
               if(!_loc2_)
               {
                  addr51:
                  invalidateProperties();
               }
            }
            return;
         }
         this._ingameStoreTabData = param1;
         if(!_loc2_)
         {
            §§goto(addr46);
         }
         §§goto(addr51);
      }
   }
}

