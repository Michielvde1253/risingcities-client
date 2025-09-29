package net.bigpoint.cityrama.view.common.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import spark.components.Group;
   import spark.skins.SparkSkin;
   
   public class StickyNoteSkin extends SparkSkin implements IStateClient2
   {
      private var _1682557459bottomTape:Group;
      
      private var _809612678contentGroup:Group;
      
      private var _1718414793leftTape:Group;
      
      private var _1569129122rightTape:Group;
      
      private var _1139886057topTape:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function StickyNoteSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
            }
            this.mxmlContent = [this._StickyNoteSkin_Group1_c(),this._StickyNoteSkin_Group2_i(),this._StickyNoteSkin_Group3_i(),this._StickyNoteSkin_Group4_i(),this._StickyNoteSkin_Group5_i(),this._StickyNoteSkin_Group6_i()];
            if(!(_loc2_ && Boolean(this)))
            {
               this.currentState = "normal";
               if(_loc2_ && _loc1_)
               {
               }
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && Boolean(this)))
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
      
      private function _StickyNoteSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.bottom = 5;
            if(_loc3_)
            {
               _loc1_.right = 5;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.top = 5;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.left = 5;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr94);
                  }
               }
               _loc1_.mxmlContent = [this._StickyNoteSkin_BriskMCDynaLib1_c()];
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr94);
            }
            §§goto(addr91);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               addr91:
               _loc1_.document = this;
               §§goto(addr94);
            }
         }
         addr94:
         return _loc1_;
      }
      
      private function _StickyNoteSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaMCSourceName = "postit_bg";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
               }
            }
            addr69:
            _loc1_.document = this;
            §§goto(addr72);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _StickyNoteSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.left = 15;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.right = 15;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.top = 28;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr109:
                  this.contentGroup = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr125);
               }
               §§goto(addr119);
            }
         }
         _loc1_.bottom = 20;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.minWidth = 0;
            if(_loc3_)
            {
               _loc1_.minHeight = 0;
               if(!_loc2_)
               {
                  _loc1_.id = "contentGroup";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr109);
               }
               addr119:
               BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
               addr125:
               return _loc1_;
            }
         }
         §§goto(addr109);
      }
      
      private function _StickyNoteSkin_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.left = 30;
               if(_loc2_)
               {
                  _loc1_.right = 30;
                  if(!_loc3_)
                  {
                     _loc1_.visible = false;
                     if(_loc2_)
                     {
                     }
                     addr58:
                     _loc1_.id = "topTape";
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr90:
                  this.topTape = _loc1_;
                  if(_loc2_ || _loc3_)
                  {
                     addr100:
                     BindingManager.executeBindings(this,"topTape",this.topTape);
                  }
               }
               _loc1_.mxmlContent = [this._StickyNoteSkin_BriskMCDynaLib2_c()];
               if(_loc2_)
               {
                  §§goto(addr58);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr100);
            }
            §§goto(addr90);
         }
         return _loc1_;
      }
      
      private function _StickyNoteSkin_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr82);
                  }
               }
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               addr79:
               _loc1_.document = this;
               §§goto(addr82);
            }
         }
         addr82:
         return _loc1_;
      }
      
      private function _StickyNoteSkin_Group4_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.bottom = 0;
            if(_loc3_)
            {
            }
            addr29:
            _loc1_.right = 30;
            if(!_loc3_)
            {
               _loc1_.visible = false;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._StickyNoteSkin_BriskMCDynaLib3_c()];
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr90:
                  BindingManager.executeBindings(this,"bottomTape",this.bottomTape);
                  §§goto(addr96);
               }
               addr63:
               _loc1_.id = "bottomTape";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     addr96:
                     return _loc1_;
                  }
               }
               addr85:
               this.bottomTape = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr90);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr85);
            }
            §§goto(addr90);
         }
         _loc1_.left = 30;
         if(_loc2_)
         {
            §§goto(addr29);
         }
         §§goto(addr63);
      }
      
      private function _StickyNoteSkin_BriskMCDynaLib3_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_bottom";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               addr64:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr64);
               }
            }
         }
         return _loc1_;
      }
      
      private function _StickyNoteSkin_Group5_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.top = 5;
               if(_loc2_)
               {
               }
               §§goto(addr52);
            }
            _loc1_.bottom = 5;
            if(_loc3_)
            {
               _loc1_.left = 0;
               if(!_loc2_)
               {
                  addr52:
                  _loc1_.visible = false;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr64);
               }
            }
            §§goto(addr86);
         }
         _loc1_.mxmlContent = [this._StickyNoteSkin_BriskMCDynaLib4_c()];
         if(_loc3_)
         {
            addr64:
            _loc1_.id = "leftTape";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr86:
                     _loc1_.document = this;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               this.leftTape = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"leftTape",this.leftTape);
               }
            }
            return _loc1_;
         }
         §§goto(addr86);
      }
      
      private function _StickyNoteSkin_BriskMCDynaLib4_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_left";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr68:
               _loc1_.document = this;
            }
            §§goto(addr71);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr68);
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _StickyNoteSkin_Group6_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.top = 5;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.bottom = 5;
                  if(_loc2_)
                  {
                     _loc1_.right = 0;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.visible = false;
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.mxmlContent = [this._StickyNoteSkin_BriskMCDynaLib5_c()];
                           if(_loc3_)
                           {
                           }
                        }
                        _loc1_.id = "rightTape";
                        if(_loc2_)
                        {
                        }
                        addr105:
                        this.rightTape = _loc1_;
                        if(!_loc3_)
                        {
                           addr110:
                           BindingManager.executeBindings(this,"rightTape",this.rightTape);
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr105);
            }
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr105);
            }
            §§goto(addr110);
         }
         return _loc1_;
      }
      
      private function _StickyNoteSkin_BriskMCDynaLib5_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_right";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomTape() : Group
      {
         return this._1682557459bottomTape;
      }
      
      public function set bottomTape(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1682557459bottomTape;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomTape",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1682557459bottomTape = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            addr73:
            return;
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._809612678contentGroup;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr77);
         }
         this._809612678contentGroup = param1;
         if(_loc3_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
               }
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get leftTape() : Group
      {
         return this._1718414793leftTape;
      }
      
      public function set leftTape(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1718414793leftTape;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1718414793leftTape = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"leftTape",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rightTape() : Group
      {
         return this._1569129122rightTape;
      }
      
      public function set rightTape(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1569129122rightTape;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1569129122rightTape = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rightTape",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get topTape() : Group
      {
         return this._1139886057topTape;
      }
      
      public function set topTape(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1139886057topTape;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topTape",_loc2_,param1));
                  }
               }
            }
            §§goto(addr78);
         }
         this._1139886057topTape = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§goto(addr59);
         }
         addr78:
      }
   }
}

