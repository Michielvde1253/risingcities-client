package net.bigpoint.cityrama.view.quest.ui.skin
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BubbleComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestToolTipComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class QuestToolTipDoneSkin extends SparkSkin implements IStateClient2
   {
      private var _399321045checkmark:BriskImageDynaLib;
      
      private var _1161120719doneText:LocaLabel;
      
      private var _1977519450headerText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:QuestToolTipComponent;
      
      public function QuestToolTipDoneSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.minWidth = 270;
                  if(!(_loc2_ && _loc2_))
                  {
                     this.minHeight = 90;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr98);
               }
            }
            this.mxmlContent = [this._QuestToolTipDoneSkin_Group1_c(),this._QuestToolTipDoneSkin_BriskImageDynaLib6_c()];
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr79);
         }
         this.currentState = "normal";
         if(!(_loc2_ && Boolean(this)))
         {
            addr79:
            this.addEventListener("creationComplete",this.___QuestToolTipDoneSkin_SparkSkin1_creationComplete);
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr98);
         }
         addr98:
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.doneText.text = ResourceManager.getInstance().getString(String("rcl.questbook.layer"),String("rcl.questbook.layer.collectReward"));
         }
      }
      
      private function _QuestToolTipDoneSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._QuestToolTipDoneSkin_BubbleComponent1_c(),this._QuestToolTipDoneSkin_VGroup1_c()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_BubbleComponent1_c() : BubbleComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BubbleComponent = new BubbleComponent();
         if(_loc3_)
         {
            _loc1_.top = 4;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.bottom = 0;
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.paddingLeft = 22;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.paddingRight = 13;
               if(_loc2_)
               {
                  _loc1_.paddingTop = 17;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.paddingBottom = 9;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  _loc1_.percentWidth = 100;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.percentHeight = 100;
                     if(!_loc3_)
                     {
                        _loc1_.gap = 3;
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.verticalAlign = "top";
                           if(!(_loc3_ && Boolean(_loc1_)))
                           {
                              _loc1_.horizontalAlign = "center";
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  _loc1_.mxmlContent = [this._QuestToolTipDoneSkin_Group2_c(),this._QuestToolTipDoneSkin_BriskImageDynaLib4_c(),this._QuestToolTipDoneSkin_HGroup2_c()];
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr129);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr129);
            }
         }
         addr129:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._QuestToolTipDoneSkin_HGroup1_c(),this._QuestToolTipDoneSkin_LocaLabel1_i()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               _loc1_.mxmlContent = [this._QuestToolTipDoneSkin_BriskImageDynaLib1_c(),this._QuestToolTipDoneSkin_BriskImageDynaLib2_c(),this._QuestToolTipDoneSkin_BriskImageDynaLib3_c()];
               §§goto(addr56);
            }
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr56);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr56:
         if(_loc3_ && _loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr54);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
         if(!(_loc2_ && _loc3_))
         {
            addr54:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr59:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _QuestToolTipDoneSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr69);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr69);
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc3_)
               {
               }
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr64);
            }
         }
         addr64:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.styleName = "questHeader";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.verticalCenter = 2;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr71:
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && _loc2_))
                        {
                           _loc1_.document = this;
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr114);
                     }
                  }
               }
            }
            this.headerText = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr108:
               BindingManager.executeBindings(this,"headerText",this.headerText);
            }
            addr114:
            return _loc1_;
         }
         _loc1_.id = "headerText";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr71);
         }
         §§goto(addr108);
      }
      
      private function _QuestToolTipDoneSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "head_line_medium";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr50);
               }
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               addr79:
               _loc1_.mxmlContent = [this._QuestToolTipDoneSkin_LocaLabel2_i(),this._QuestToolTipDoneSkin_BriskImageDynaLib5_i()];
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr93);
               }
            }
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.paddingLeft = 27;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.gap = 10;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr79);
                  }
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         addr93:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.styleName = "questTaskNormal";
               if(_loc2_)
               {
                  _loc1_.id = "doneText";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr79);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr79);
            }
         }
         this.doneText = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            BindingManager.executeBindings(this,"doneText",this.doneText);
         }
         addr79:
         return _loc1_;
      }
      
      private function _QuestToolTipDoneSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_green";
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr95);
               }
            }
            §§goto(addr74);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ || _loc2_)
         {
            _loc1_.id = "checkmark";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr74:
                     _loc1_.document = this;
                     if(!(_loc2_ && _loc2_))
                     {
                        addr84:
                        this.checkmark = _loc1_;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr95);
                     }
                     BindingManager.executeBindings(this,"checkmark",this.checkmark);
                     §§goto(addr95);
                  }
                  addr95:
                  return _loc1_;
               }
            }
            §§goto(addr84);
         }
         §§goto(addr74);
      }
      
      private function _QuestToolTipDoneSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.top = 0;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.left = 16;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr86);
               }
            }
            §§goto(addr78);
         }
         _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr78:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr86);
         }
         addr86:
         return _loc1_;
      }
      
      public function ___QuestToolTipDoneSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get checkmark() : BriskImageDynaLib
      {
         return this._399321045checkmark;
      }
      
      public function set checkmark(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._399321045checkmark;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._399321045checkmark = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkmark",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get doneText() : LocaLabel
      {
         return this._1161120719doneText;
      }
      
      public function set doneText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1161120719doneText;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"doneText",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1161120719doneText = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr59);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get headerText() : LocaLabel
      {
         return this._1977519450headerText;
      }
      
      public function set headerText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1977519450headerText;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1977519450headerText = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerText",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : QuestToolTipComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:QuestToolTipComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._213507019hostComponent = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr68:
      }
   }
}

