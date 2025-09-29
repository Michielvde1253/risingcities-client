package net.bigpoint.cityrama.view.common.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.TabBar;
   import spark.components.TitleWindow;
   import spark.events.IndexChangeEvent;
   
   public class PaperPopupWindow extends TitleWindow
   {
      public static const BACK:String = "back";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         BACK = "back";
         if(_loc1_)
         {
         }
         §§goto(addr46);
      }
      
      private static var _skinParts:Object = {
         "moveArea":false,
         "closeButton":false,
         "controlBarGroup":false,
         "contentGroup":false,
         "backButton":false,
         "tabBar":false,
         "sideMenu":false,
         "titleDisplay":false
      };
      
      addr46:
      
      public var backButton:DynamicImageButton;
      
      public var sideMenu:Group;
      
      public var tabBar:TabBar;
      
      private var _showBackButton:Boolean;
      
      private var _showBackButtonChanged:Boolean;
      
      private var _tabDataDirty:Boolean;
      
      private var _tabData:ArrayCollection;
      
      public function PaperPopupWindow()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            super.partAdded(param1,param2);
            if(_loc3_ || _loc3_)
            {
               if(param2 == this.backButton)
               {
                  if(_loc3_)
                  {
                     this.addBackButtonListeners();
                     if(_loc3_ || Boolean(param2))
                     {
                     }
                  }
                  §§goto(addr125);
               }
               else if(param2 == closeButton)
               {
                  if(!_loc4_)
                  {
                     this.addCloseButtonListeners();
                     if(_loc3_)
                     {
                     }
                     §§goto(addr125);
                  }
               }
               else if(param2 == this.tabBar)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     this.addTabBarListener();
                     if(_loc4_ && _loc3_)
                     {
                     }
                     §§goto(addr125);
                  }
               }
               addr84:
               §§push(param2 is BriskMCDynaLib);
               if(_loc3_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr125);
                  }
                  addr114:
                  §§push(param2 is BriskImageDynaLib);
               }
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr125);
                  }
               }
               §§goto(addr125);
            }
            (param2 as BriskMCDynaLib).addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.handleComplete);
            if(_loc3_)
            {
               §§goto(addr114);
            }
            addr125:
            (param2 as BriskImageDynaLib).addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.handleComplete);
            return;
         }
         §§goto(addr84);
      }
      
      override public function set title(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(super.title != param1)
            {
               if(_loc3_)
               {
               }
               addr43:
               invalidateProperties();
            }
            §§goto(addr45);
         }
         super.title = param1;
         if(_loc2_ || Boolean(param1))
         {
            §§goto(addr43);
         }
         addr45:
      }
      
      private function handleComplete(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            param1.target.removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.handleComplete);
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr43);
         }
         invalidateSize();
         addr43:
      }
      
      private function addBackButtonListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.backButton.addEventListener(MouseEvent.CLICK,this.handleBackClick);
         }
      }
      
      private function addCloseButtonListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            closeButton.addEventListener(MouseEvent.CLICK,this.handleCloseClick);
            if(_loc2_ || Boolean(this))
            {
               closeButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.close");
            }
         }
      }
      
      private function addTabBarListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.tabBar.addEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
         }
      }
      
      override protected function partRemoved(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super.partRemoved(param1,param2);
            if(_loc4_)
            {
            }
            §§goto(addr83);
         }
         if(param2 == this.backButton)
         {
            if(_loc4_ || Boolean(this))
            {
               this.removeBackButtonListeners();
               if(_loc3_ && Boolean(this))
               {
               }
            }
            else
            {
               addr76:
            }
         }
         else if(param2 == closeButton)
         {
            if(_loc4_ || Boolean(param2))
            {
               this.removeCloseButtonListeners();
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr76);
               }
            }
            §§goto(addr83);
         }
         else if(param2 == this.tabBar)
         {
            if(_loc4_)
            {
               §§goto(addr83);
            }
         }
         addr83:
         this.removeTabBarListener();
      }
      
      private function removeBackButtonListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            this.backButton.removeEventListener(MouseEvent.CLICK,this.handleBackClick);
         }
      }
      
      private function removeCloseButtonListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            closeButton.removeEventListener(MouseEvent.CLICK,this.handleCloseClick);
         }
      }
      
      private function removeTabBarListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.tabBar.removeEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
         }
      }
      
      override public function get styleName() : Object
      {
         return super.styleName;
      }
      
      override public function set styleName(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(param1 != super.styleName)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr45);
         }
         super.styleName = param1;
         if(!_loc3_)
         {
            invalidateDisplayList();
         }
         addr45:
      }
      
      public function get showBackButton() : Boolean
      {
         return this._showBackButton;
      }
      
      public function set showBackButton(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 != this._showBackButton)
            {
               if(_loc3_)
               {
                  this._showBackButton = param1;
                  if(_loc2_)
                  {
                  }
               }
               addr44:
               invalidateProperties();
            }
            §§goto(addr46);
         }
         this._showBackButtonChanged = true;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr44);
         }
         addr46:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               §§push(this._showBackButtonChanged);
               if(_loc2_ || _loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ || _loc1_)
                     {
                        this._showBackButtonChanged = false;
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr157);
                  }
                  addr85:
                  §§push(Boolean(this._tabData));
                  if(!(_loc1_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc1_ && Boolean(this))
                        {
                        }
                        addr116:
                        §§push(§§pop());
                     }
                  }
                  §§pop();
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(this._tabDataDirty);
                     if(!_loc1_)
                     {
                        §§goto(addr116);
                     }
                  }
                  §§goto(addr157);
               }
               if(§§pop())
               {
                  if(_loc2_ || Boolean(this))
                  {
                     if(this.tabBar)
                     {
                        if(!(_loc1_ && Boolean(this)))
                        {
                           addr142:
                           this._tabDataDirty = false;
                           if(_loc2_ || _loc1_)
                           {
                           }
                        }
                     }
                  }
                  addr152:
                  this.tabBar.dataProvider = this._tabData;
               }
               addr157:
               return;
            }
            this.backButton.visible = this._showBackButton;
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr142);
         }
         invalidateDisplayList();
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr85);
         }
         §§goto(addr152);
      }
      
      private function handleCloseClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            dispatchEvent(new Event(Event.CLOSE,true));
         }
      }
      
      private function handleBackClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            dispatchEvent(new Event(BACK,true));
         }
      }
      
      private function handleTabIndexChanged(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(this._tabData[param1.newIndex].isLocked)
            {
               if(_loc3_)
               {
               }
            }
            else
            {
               dispatchEvent(param1);
            }
            §§goto(addr47);
         }
         param1.stopImmediatePropagation();
         if(_loc3_)
         {
            return;
         }
         addr47:
      }
      
      public function set tabData(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(!RandomUtilities.isEqual(param1,this._tabData))
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  this._tabData = param1;
                  if(_loc3_)
                  {
                  }
                  addr70:
                  invalidateProperties();
               }
            }
            §§goto(addr72);
         }
         this.tabBar.dataProvider = this._tabData;
         if(!_loc2_)
         {
            this._tabDataDirty = true;
            if(_loc3_ || _loc2_)
            {
               §§goto(addr70);
            }
         }
         addr72:
      }
   }
}

