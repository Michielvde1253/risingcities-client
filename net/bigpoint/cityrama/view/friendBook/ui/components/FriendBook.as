package net.bigpoint.cityrama.view.friendBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.friendBook.ui.skins.FriendTabBarSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.TabBar;
   import spark.events.IndexChangeEvent;
   
   public class FriendBook extends PaperPopupWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || FriendBook)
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
      
      private var _951530617content:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _tabs:ArrayCollection;
      
      private var _tabsIsDirty:Boolean;
      
      public var tabEventEnabled:Boolean = true;
      
      public function FriendBook()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               addr63:
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._FriendBook_Array1_c);
               §§goto(addr69);
            }
            this.styleName = "friendBook";
            if(_loc2_ || Boolean(this))
            {
            }
            addr69:
            return;
         }
         this.showBackButton = false;
         if(_loc1_)
         {
         }
         §§goto(addr63);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr46);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         addr46:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      public function set tabs(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._tabs))
            {
               if(_loc2_ || _loc2_)
               {
                  this._tabsIsDirty = true;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               this._tabs = param1;
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(_loc2_ || _loc1_)
            {
               §§push(this._tabsIsDirty);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                  }
                  §§goto(addr104);
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc1_)
                  {
                     §§pop();
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§push(Boolean(this._tabs));
                        if(_loc1_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr104);
                  }
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr104);
            }
            addr96:
            tabBar.dataProvider = this._tabs;
            if(_loc2_)
            {
               addr104:
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     addr107:
                     dispatchEvent(new IndexChangeEvent(IndexChangeEvent.CHANGE));
                  }
               }
               return;
               §§push(this.tabEventEnabled);
            }
            §§goto(addr107);
         }
         this._tabsIsDirty = false;
         if(!(_loc1_ && _loc1_))
         {
            §§goto(addr96);
         }
         §§goto(addr107);
      }
      
      private function handleIndexChange(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(this.tabEventEnabled)
            {
               if(!(_loc2_ && _loc2_))
               {
                  dispatchEvent(param1);
               }
            }
         }
      }
      
      private function _FriendBook_Array1_c() : Array
      {
         return [this._FriendBook_TabBar1_i(),this._FriendBook_Group1_i()];
      }
      
      private function _FriendBook_TabBar1_i() : TabBar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TabBar = new TabBar();
         if(!_loc2_)
         {
            _loc1_.requireSelection = true;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(this))
               {
               }
               addr68:
               _loc1_.addEventListener("change",this.__tabBar_change);
               if(!_loc2_)
               {
                  addr75:
                  _loc1_.id = "tabBar";
                  if(!(_loc2_ && _loc2_))
                  {
                     addr85:
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr117);
                     }
                  }
               }
               tabBar = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr117);
            }
            BindingManager.executeBindings(this,"tabBar",tabBar);
            §§goto(addr117);
         }
         _loc1_.top = 0;
         if(_loc3_ || _loc2_)
         {
            _loc1_.left = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.setStyle("skinClass",FriendTabBarSkin);
               if(!_loc2_)
               {
                  §§goto(addr68);
               }
               §§goto(addr85);
            }
            addr117:
            return _loc1_;
         }
         §§goto(addr75);
      }
      
      public function __tabBar_change(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.handleIndexChange(param1);
         }
      }
      
      private function _FriendBook_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.left = 30;
            if(_loc2_)
            {
               _loc1_.right = 30;
               if(!_loc3_)
               {
                  _loc1_.top = 60;
                  if(_loc2_)
                  {
                     _loc1_.bottom = 20;
                     if(_loc2_)
                     {
                        _loc1_.id = "content";
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr88);
         }
         this.content = _loc1_;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr88);
         }
         addr88:
         BindingManager.executeBindings(this,"content",this.content);
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get content() : Group
      {
         return this._951530617content;
      }
      
      public function set content(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._951530617content;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr36:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     addr42:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"content",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._951530617content = param1;
         if(!_loc4_)
         {
            §§goto(addr36);
         }
         §§goto(addr42);
      }
   }
}

