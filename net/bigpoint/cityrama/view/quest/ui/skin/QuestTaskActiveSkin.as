package net.bigpoint.cityrama.view.quest.ui.skin
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestTaskComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class QuestTaskActiveSkin extends SparkSkin implements IStateClient2
   {
      private var _43132014gfxIcon:BriskImageDynaLib;
      
      private var _1977519450headerText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:QuestTaskComponent;
      
      public function QuestTaskActiveSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.width = 470;
                  if(_loc2_)
                  {
                     this.mxmlContent = [this._QuestTaskActiveSkin_HGroup1_c()];
                     if(_loc2_ || _loc2_)
                     {
                        this.currentState = "normal";
                        if(_loc1_)
                        {
                        }
                     }
                  }
               }
               this.addEventListener("creationComplete",this.___QuestTaskActiveSkin_SparkSkin1_creationComplete);
               if(!_loc1_)
               {
                  states = [new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && Boolean(param1))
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
      }
      
      private function _QuestTaskActiveSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc2_)
                  {
                     _loc1_.gap = 10;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.mxmlContent = [this._QuestTaskActiveSkin_Group1_c(),this._QuestTaskActiveSkin_LocaLabel1_i(),this._QuestTaskActiveSkin_Group2_c()];
               §§goto(addr57);
            }
            _loc1_.height = 45;
            if(_loc3_)
            {
            }
            §§goto(addr57);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr57:
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _QuestTaskActiveSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 79;
            if(_loc2_ || _loc2_)
            {
            }
            addr77:
            _loc1_.document = this;
            §§goto(addr80);
         }
         _loc1_.height = 45;
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._QuestTaskActiveSkin_BriskImageDynaLib1_c(),this._QuestTaskActiveSkin_BriskImageDynaLib2_i()];
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            addr80:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr77);
            }
         }
         §§goto(addr77);
      }
      
      private function _QuestTaskActiveSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_minipostit_activ";
               if(_loc3_)
               {
               }
               addr47:
               _loc1_.document = this;
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr47);
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _QuestTaskActiveSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = -8.5;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "gfxIcon";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                        addr89:
                        this.gfxIcon = _loc1_;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  BindingManager.executeBindings(this,"gfxIcon",this.gfxIcon);
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr89);
            }
         }
         return _loc1_;
      }
      
      private function _QuestTaskActiveSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.styleName = "questTaskActive";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "headerText";
                  if(_loc3_)
                  {
                  }
               }
               addr63:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr68:
                  this.headerText = _loc1_;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               BindingManager.executeBindings(this,"headerText",this.headerText);
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               §§goto(addr63);
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _QuestTaskActiveSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._QuestTaskActiveSkin_BriskImageDynaLib3_c(),this._QuestTaskActiveSkin_BriskImageDynaLib4_c(),this._QuestTaskActiveSkin_BriskImageDynaLib5_c()];
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr63);
            }
         }
         _loc1_.document = this;
         addr63:
         return _loc1_;
      }
      
      private function _QuestTaskActiveSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_optionsPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "options_frame";
                     if(_loc3_)
                     {
                     }
                     addr69:
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr69);
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _QuestTaskActiveSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_optionsPopup";
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr63:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr68:
                        _loc1_.document = this;
                     }
                  }
               }
               return _loc1_;
            }
         }
         _loc1_.dynaBmpSourceName = "options_bg_off";
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr63);
         }
         §§goto(addr68);
      }
      
      private function _QuestTaskActiveSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_gray";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr68:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr68);
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      public function ___QuestTaskActiveSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get gfxIcon() : BriskImageDynaLib
      {
         return this._43132014gfxIcon;
      }
      
      public function set gfxIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._43132014gfxIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._43132014gfxIcon = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gfxIcon",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get headerText() : LocaLabel
      {
         return this._1977519450headerText;
      }
      
      public function set headerText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1977519450headerText;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr72);
         }
         this._1977519450headerText = param1;
         if(_loc3_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerText",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : QuestTaskComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:QuestTaskComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

