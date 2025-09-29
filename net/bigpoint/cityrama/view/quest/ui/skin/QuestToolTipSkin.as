package net.bigpoint.cityrama.view.quest.ui.skin
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BubbleComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestToolTipComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class QuestToolTipSkin extends SparkSkin implements IStateClient2
   {
      private var _399321045checkmark:BriskImageDynaLib;
      
      private var _43132014gfxIcon:BriskImageDynaLib;
      
      private var _1977519450headerText:LocaLabel;
      
      private var _410147758taskText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:QuestToolTipComponent;
      
      public function QuestToolTipSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc2_ || Boolean(this))
               {
                  this.minWidth = 270;
                  if(!_loc1_)
                  {
                     this.minHeight = 90;
                     if(_loc1_ && _loc2_)
                     {
                     }
                     addr80:
                     this.currentState = "normal";
                     if(_loc2_)
                     {
                        this.addEventListener("creationComplete",this.___QuestToolTipSkin_SparkSkin1_creationComplete);
                        if(_loc1_)
                        {
                        }
                     }
                  }
               }
               this.mxmlContent = [this._QuestToolTipSkin_Group1_c(),this._QuestToolTipSkin_BriskImageDynaLib7_c()];
               if(!(_loc1_ && Boolean(this)))
               {
                  §§goto(addr80);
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
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr65);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || _loc3_)
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr65:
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
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
      }
      
      private function _QuestToolTipSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._QuestToolTipSkin_BubbleComponent1_c(),this._QuestToolTipSkin_VGroup1_c()];
                  if(_loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr65);
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_BubbleComponent1_c() : BubbleComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BubbleComponent = new BubbleComponent();
         if(!_loc2_)
         {
            _loc1_.top = 4;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               addr42:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr50);
            }
            §§goto(addr47);
         }
         _loc1_.bottom = 0;
         if(!_loc2_)
         {
            §§goto(addr42);
         }
         addr47:
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.paddingLeft = 22;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.paddingRight = 13;
               if(!_loc3_)
               {
                  _loc1_.paddingTop = 17;
                  if(!_loc3_)
                  {
                     _loc1_.paddingBottom = 9;
                     if(_loc2_)
                     {
                        _loc1_.percentWidth = 100;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        addr124:
                        _loc1_.document = this;
                     }
                  }
                  §§goto(addr127);
               }
               §§goto(addr114);
            }
            addr76:
            _loc1_.verticalAlign = "top";
            if(_loc2_)
            {
               §§goto(addr81);
            }
            §§goto(addr124);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.gap = 3;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr76);
            }
            addr81:
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._QuestToolTipSkin_Group2_c(),this._QuestToolTipSkin_BriskImageDynaLib4_c(),this._QuestToolTipSkin_HGroup2_c()];
               if(!(_loc3_ && Boolean(this)))
               {
                  addr114:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr124);
                     }
                  }
                  §§goto(addr127);
               }
            }
            addr127:
            return _loc1_;
         }
         §§goto(addr114);
      }
      
      private function _QuestToolTipSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._QuestToolTipSkin_HGroup1_c(),this._QuestToolTipSkin_LocaLabel1_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr66);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc3_)
               {
               }
               addr90:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     addr100:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._QuestToolTipSkin_BriskImageDynaLib1_c(),this._QuestToolTipSkin_BriskImageDynaLib2_c(),this._QuestToolTipSkin_BriskImageDynaLib3_c()];
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr90);
               }
            }
         }
         §§goto(addr100);
      }
      
      private function _QuestToolTipSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(_loc1_))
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
      
      private function _QuestToolTipSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc2_)
               {
               }
               §§goto(addr49);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.styleName = "questHeader";
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 2;
               if(_loc2_)
               {
               }
               addr56:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr66:
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr99);
               }
               this.headerText = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr99);
            }
            BindingManager.executeBindings(this,"headerText",this.headerText);
            addr99:
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.id = "headerText";
            if(!_loc3_)
            {
               §§goto(addr56);
            }
         }
         §§goto(addr66);
      }
      
      private function _QuestToolTipSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "head_line_medium";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr107);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.paddingLeft = 20;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.gap = 10;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._QuestToolTipSkin_BriskImageDynaLib5_i(),this._QuestToolTipSkin_LocaLabel2_i(),this._QuestToolTipSkin_BriskImageDynaLib6_i()];
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr104);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               addr104:
               _loc1_.document = this;
               §§goto(addr107);
            }
         }
         addr107:
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "task50014";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.id = "gfxIcon";
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr104:
                     BindingManager.executeBindings(this,"gfxIcon",this.gfxIcon);
                  }
               }
            }
            §§goto(addr110);
         }
         this.gfxIcon = _loc1_;
         if(_loc3_)
         {
            §§goto(addr104);
         }
         addr110:
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.styleName = "questTaskNormal";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr95);
            }
            addr79:
            this.taskText = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               BindingManager.executeBindings(this,"taskText",this.taskText);
            }
            §§goto(addr95);
         }
         _loc1_.id = "taskText";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr95);
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr79);
         }
         addr95:
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "checkmark_gray";
               if(_loc3_)
               {
               }
               addr57:
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "checkmark";
                  if(_loc3_)
                  {
                     addr72:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                     addr94:
                     this.checkmark = _loc1_;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        BindingManager.executeBindings(this,"checkmark",this.checkmark);
                     }
                  }
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     §§goto(addr94);
                  }
               }
            }
            _loc1_.verticalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr57);
            }
            §§goto(addr72);
         }
         return _loc1_;
      }
      
      private function _QuestToolTipSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(_loc3_)
            {
            }
            addr58:
            _loc1_.document = this;
            §§goto(addr61);
         }
         _loc1_.top = 0;
         if(_loc2_)
         {
            _loc1_.left = 16;
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            addr61:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      public function ___QuestToolTipSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._399321045checkmark = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkmark",_loc2_,param1));
         addr73:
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
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gfxIcon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr63);
         }
         this._43132014gfxIcon = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr63:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1977519450headerText = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerText",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get taskText() : LocaLabel
      {
         return this._410147758taskText;
      }
      
      public function set taskText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._410147758taskText;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._410147758taskText = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"taskText",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

