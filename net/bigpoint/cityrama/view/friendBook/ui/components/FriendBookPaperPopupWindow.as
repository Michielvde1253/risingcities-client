package net.bigpoint.cityrama.view.friendBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.view.common.components.*;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.cityrama.view.friendBook.ui.skins.FriendBookPaperPopupSkin;
   import spark.components.Button;
   import spark.components.Group;
   import spark.components.TitleWindow;
   
   public class FriendBookPaperPopupWindow extends TitleWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && FriendBookPaperPopupWindow))
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "actionButton":false,
            "actionButton1":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      public var backButton:DynamicImageButton;
      
      public var sideMenu:Group;
      
      public var actionButton:Button;
      
      public var actionButton1:Button;
      
      private var _showBackButton:Boolean;
      
      private var _showBackButtonChanged:Boolean;
      
      private var _sideMenuComponent:SideMenuFriendBook;
      
      public function FriendBookPaperPopupWindow()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               this.styleName = "friendbook";
               if(_loc1_)
               {
               }
               addr47:
               width = 785;
               if(!(_loc1_ && _loc1_))
               {
                  height = 430;
                  if(_loc1_ && Boolean(this))
                  {
                  }
                  §§goto(addr80);
               }
            }
            §§goto(addr74);
         }
         this.showBackButton = false;
         if(_loc2_)
         {
            §§goto(addr47);
         }
         addr74:
         this.addEventListener(Event.ADDED_TO_STAGE,this.handleAdded);
         addr80:
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super.partAdded(param1,param2);
            if(_loc3_)
            {
               if(param2 == this.backButton)
               {
                  if(_loc3_)
                  {
                     this.addBackButtonListeners();
                     if(_loc4_)
                     {
                     }
                     addr49:
                     (param2 as BriskMCDynaLib).addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.handleComplete);
                     if(_loc4_)
                     {
                     }
                     §§goto(addr87);
                  }
               }
               else if(param2 == closeButton)
               {
                  if(!_loc4_)
                  {
                     this.addCloseButtonListeners();
                     if(_loc4_)
                     {
                     }
                     addr87:
                     if(param2 == this.sideMenu)
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                     return;
                  }
               }
               §§push(param2 is BriskMCDynaLib);
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§goto(addr49);
                     }
                     addr72:
                     (param2 as BriskImageDynaLib).addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.handleComplete);
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr49);
                  }
               }
               addr69:
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§goto(addr72);
                  }
                  addr109:
                  §§push(this._sideMenuComponent);
                  if(_loc3_)
                  {
                     §§push(100);
                     if(_loc3_)
                     {
                        §§pop().percentWidth = §§pop();
                        addr137:
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§push(this._sideMenuComponent);
                        }
                        this.sideMenu.addElement(this._sideMenuComponent);
                        §§goto(addr49);
                     }
                     addr134:
                     §§pop().percentHeight = §§pop();
                     if(!_loc4_)
                     {
                        §§goto(addr137);
                     }
                     §§goto(addr49);
                  }
                  §§goto(addr134);
                  §§push(100);
               }
               §§goto(addr49);
            }
            §§goto(addr69);
            §§push(param2 is BriskImageDynaLib);
         }
         this._sideMenuComponent = new SideMenuFriendBook();
         if(!(_loc4_ && Boolean(param2)))
         {
            §§goto(addr109);
         }
         §§goto(addr49);
      }
      
      private function handleComplete(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            param1.target.removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.handleComplete);
            if(_loc3_)
            {
            }
            §§goto(addr39);
         }
         invalidateSize();
         addr39:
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
      
      override public function set title(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(super.title != param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr41);
         }
         super.title = param1;
         if(!_loc2_)
         {
            invalidateProperties();
         }
         addr41:
      }
      
      private function addCloseButtonListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            closeButton.addEventListener(MouseEvent.CLICK,this.handleCloseClick);
            if(!_loc1_)
            {
               closeButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.close"));
            }
         }
      }
      
      override protected function partRemoved(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            super.partRemoved(param1,param2);
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr78);
         }
         if(param2 == this.backButton)
         {
            if(_loc3_ || Boolean(param2))
            {
               this.removeBackButtonListeners();
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            else
            {
               addr76:
               this.removeCloseButtonListeners();
            }
         }
         else if(param2 == closeButton)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr76);
            }
         }
         addr78:
      }
      
      private function removeBackButtonListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.backButton.removeEventListener(MouseEvent.CLICK,this.handleBackClick);
         }
      }
      
      private function removeCloseButtonListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            closeButton.removeEventListener(MouseEvent.CLICK,this.handleCloseClick);
         }
      }
      
      override public function get styleName() : Object
      {
         return super.styleName;
      }
      
      override public function set styleName(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            if(param1 != super.styleName)
            {
               if(_loc2_)
               {
               }
               addr44:
               invalidateDisplayList();
            }
            §§goto(addr46);
         }
         super.styleName = param1;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr44);
         }
         addr46:
      }
      
      public function get showBackButton() : Boolean
      {
         return this._showBackButton;
      }
      
      public function set showBackButton(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            if(param1 != this._showBackButton)
            {
               if(!_loc3_)
               {
                  this._showBackButton = param1;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this._showBackButtonChanged = true;
         if(!(_loc3_ && _loc2_))
         {
            invalidateProperties();
         }
         addr50:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(!_loc1_)
            {
               if(this._showBackButtonChanged)
               {
                  if(_loc2_)
                  {
                     this._showBackButtonChanged = false;
                     if(!(_loc1_ && Boolean(this)))
                     {
                        this.backButton.visible = this._showBackButton;
                        if(_loc2_ || _loc1_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr63);
            }
         }
         invalidateDisplayList();
         addr63:
      }
      
      private function handleCloseClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            dispatchEvent(new Event(Event.CLOSE,true));
         }
      }
      
      private function handleBackClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            dispatchEvent(new Event(PaperPopupWindow.BACK,true));
         }
      }
      
      public function resetToFriend_TAB() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:FriendBookPaperPopupSkin = skin as FriendBookPaperPopupSkin;
         if(!_loc2_)
         {
            _loc1_.resetToFriend_TAB();
         }
      }
      
      public function switchToTab(param1:String) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:FriendBookPaperPopupSkin = null;
         if(_loc4_ || Boolean(_loc3_))
         {
            if(this.skin is FriendBookPaperPopupSkin)
            {
            }
            §§goto(addr103);
         }
         _loc2_ = this.skin as FriendBookPaperPopupSkin;
         var _loc3_:* = param1;
         if(_loc4_)
         {
            §§push("invite");
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§push(_loc3_);
               if(!_loc5_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc5_ && Boolean(_loc3_))
                     {
                     }
                     §§goto(addr101);
                  }
                  else
                  {
                     §§push("friends");
                  }
                  §§goto(addr93);
               }
               §§goto(addr92);
            }
            addr92:
            if(§§pop() === §§pop())
            {
               addr93:
               §§push(1);
               if(!_loc5_)
               {
                  addr96:
               }
               §§goto(addr101);
            }
            else
            {
               §§push(2);
            }
            addr101:
            switch(§§pop())
            {
               case 0:
                  _loc2_.clickAction();
                  if(_loc4_)
                  {
                  }
                  break;
               case 1:
                  _loc2_.clickAction1();
                  if(_loc4_)
                  {
                     break;
                  }
            }
            addr103:
            return;
            §§push(_loc3_);
         }
         §§push(0);
         if(_loc5_)
         {
            §§goto(addr96);
         }
         §§goto(addr101);
      }
      
      private function handleAdded(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.removeEventListener(Event.ADDED_TO_STAGE,this.handleAdded);
            if(!_loc2_)
            {
               this.title = ResourceManager.getInstance().getString(String("rcl.booklayer.architect"),String("rcl.booklayer.architect.title"));
            }
         }
      }
      
      public function get sideMenuComponent() : SideMenuFriendBook
      {
         return this._sideMenuComponent;
      }
   }
}

