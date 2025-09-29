package net.bigpoint.cityrama.view.cinema.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.cinema.vo.CinemaLayerVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class CinemaVideoAvailableComponent extends Group
   {
      public static const EVENT_PLAY_CLICKED:String = "EVENT_PLAY_CLICKED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && CinemaVideoAvailableComponent))
      {
         EVENT_PLAY_CLICKED = "EVENT_PLAY_CLICKED";
      }
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _8439162mainText:LocaLabel;
      
      private var _1097557894playButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CinemaLayerVo;
      
      private var _isDirty:Boolean;
      
      public function CinemaVideoAvailableComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr57);
            }
            §§goto(addr52);
         }
         this.width = 515;
         if(_loc1_)
         {
            addr52:
            this.height = 240;
            if(_loc2_)
            {
            }
            §§goto(addr57);
         }
         addr57:
         this.mxmlContent = [this._CinemaVideoAvailableComponent_BriskImageDynaLib1_c(),this._CinemaVideoAvailableComponent_HGroup1_c()];
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || Boolean(param1))
            {
               return;
            }
         }
         addr40:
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
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(_loc1_ || _loc1_)
            {
               §§push(Boolean(this._data));
               if(!_loc2_)
               {
                  addr46:
                  if(§§pop())
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§pop();
                        if(!_loc2_)
                        {
                           §§push(this._isDirty);
                           if(_loc1_)
                           {
                           }
                        }
                        addr79:
                        this.mainText.text = this._data.layerText;
                        if(_loc1_)
                        {
                           addr87:
                           §§push(this.playButton);
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this._data);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(§§pop().buttonLabel);
                                 if(!_loc2_)
                                 {
                                    §§pop().label = §§pop();
                                    if(!_loc2_)
                                    {
                                       addr118:
                                       §§push(this.playButton);
                                       if(_loc2_)
                                       {
                                       }
                                       addr135:
                                       §§pop().enabled = true;
                                    }
                                 }
                                 addr125:
                                 §§pop().toolTip = §§pop();
                                 if(_loc2_ && _loc1_)
                                 {
                                 }
                              }
                              addr124:
                              §§goto(addr125);
                              §§push(§§pop().buttonTooltip);
                           }
                           §§goto(addr124);
                           §§push(this._data);
                        }
                        §§goto(addr135);
                        §§push(this.playButton);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc2_ && _loc1_)
                     {
                     }
                     §§goto(addr87);
                  }
               }
               §§goto(addr46);
               §§push(§§pop());
            }
            return;
         }
         this._isDirty = false;
         if(_loc1_ || _loc2_)
         {
            this.headerLabel.text = this._data.headerText;
            if(_loc1_)
            {
               §§goto(addr79);
            }
         }
         §§goto(addr118);
      }
      
      private function handlePlayClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.playButton.enabled = false;
            if(_loc2_)
            {
               dispatchEvent(new Event(EVENT_PLAY_CLICKED,true,true));
            }
         }
      }
      
      public function set data(param1:CinemaLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr58:
               this._isDirty = true;
               if(!(_loc2_ && _loc3_))
               {
                  invalidateProperties();
               }
            }
            §§goto(addr70);
         }
         this._data = param1;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr58);
         }
         addr70:
      }
      
      private function _CinemaVideoAvailableComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "bluepost_upselling";
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.top = 24;
            if(_loc3_ || _loc2_)
            {
               _loc1_.bottom = 10;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.percentWidth = 94;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr62);
               }
            }
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc3_))
            {
               addr62:
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
               §§goto(addr77);
            }
            §§goto(addr108);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc2_ && _loc3_))
         {
            addr77:
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._CinemaVideoAvailableComponent_Group2_c(),this._CinemaVideoAvailableComponent_Group4_c()];
               if(_loc3_ || _loc2_)
               {
                  addr108:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr121);
               }
            }
            _loc1_.document = this;
            addr121:
            return _loc1_;
         }
         §§goto(addr62);
      }
      
      private function _CinemaVideoAvailableComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 50;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._CinemaVideoAvailableComponent_Group3_c(),this._CinemaVideoAvailableComponent_BriskImageDynaLib4_c()];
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
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.verticalCenter = 0;
         if(!(_loc2_ && _loc3_))
         {
            addr42:
            _loc1_.width = 195;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr52:
               _loc1_.height = 195;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._CinemaVideoAvailableComponent_BriskImageDynaLib2_c(),this._CinemaVideoAvailableComponent_BriskImageDynaLib3_c()];
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr86);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
            addr86:
            return _loc1_;
         }
         §§goto(addr52);
      }
      
      private function _CinemaVideoAvailableComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr54);
         }
         _loc1_.dynaBmpSourceName = "special_cardboard_big";
         if(_loc3_ || Boolean(this))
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
      
      private function _CinemaVideoAvailableComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_largeGoodIcons";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ressource_rc_big";
               if(_loc2_)
               {
               }
               §§goto(addr81);
            }
            _loc1_.horizontalCenter = 0;
            §§goto(addr51);
         }
         _loc1_.verticalCenter = 0;
         if(_loc2_ || _loc2_)
         {
            addr51:
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     addr78:
                     _loc1_.document = this;
                  }
               }
            }
            addr81:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _CinemaVideoAvailableComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.top = -2;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr87);
               }
            }
            addr84:
            _loc1_.document = this;
            §§goto(addr87);
         }
         _loc1_.left = 18;
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr87:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _CinemaVideoAvailableComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 50;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._CinemaVideoAvailableComponent_VGroup1_c()];
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ && Boolean(this))
               {
               }
               _loc1_.height = 195;
               addr44:
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr109:
               _loc1_.document = this;
               §§goto(addr112);
            }
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.gap = 1;
                  if(!_loc3_)
                  {
                     §§goto(addr93);
                  }
               }
            }
            §§goto(addr109);
         }
         _loc1_.width = 240;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr44);
         }
         addr93:
         _loc1_.mxmlContent = [this._CinemaVideoAvailableComponent_Group5_c(),this._CinemaVideoAvailableComponent_HGroup3_c(),this._CinemaVideoAvailableComponent_MultistateButton1_i()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
         }
         addr112:
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 40;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._CinemaVideoAvailableComponent_BlueBarComponent1_c(),this._CinemaVideoAvailableComponent_BriskImageDynaLib5_c(),this._CinemaVideoAvailableComponent_HGroup2_c()];
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr63);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr63);
               }
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_rewardLayer";
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.dynaBmpSourceName = "icon_cinema";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 70;
            if(_loc3_)
            {
               _loc1_.percentHeight = 98;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.mxmlContent = [this._CinemaVideoAvailableComponent_LocaLabel1_i()];
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr96);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr96:
               _loc1_.document = this;
               §§goto(addr99);
            }
         }
         addr99:
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "fieldInfoHeader";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!_loc2_)
                  {
                     _loc1_.id = "headerLabel";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        if(!_loc1_.document)
                        {
                           if(!_loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc3_ || Boolean(this))
                              {
                              }
                           }
                        }
                     }
                  }
                  addr89:
                  BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
               }
               §§goto(addr95);
            }
         }
         this.headerLabel = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                  }
               }
               addr70:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
               §§goto(addr83);
            }
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
            }
            addr83:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._CinemaVideoAvailableComponent_LocaLabel2_i()];
         if(_loc3_ && Boolean(_loc1_))
         {
         }
         §§goto(addr70);
      }
      
      private function _CinemaVideoAvailableComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "eventRuntime";
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.id = "mainText";
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr74:
                  this.mainText = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     addr84:
                     BindingManager.executeBindings(this,"mainText",this.mainText);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr74);
            }
         }
         return _loc1_;
      }
      
      private function _CinemaVideoAvailableComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 200;
            if(_loc3_ || _loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr91:
               BindingManager.executeBindings(this,"playButton",this.playButton);
            }
            §§goto(addr97);
         }
         _loc1_.addEventListener("click",this.__playButton_click);
         if(_loc3_)
         {
            _loc1_.id = "playButton";
            if(_loc2_)
            {
            }
            addr76:
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr81);
            }
            §§goto(addr91);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr76);
            }
         }
         addr81:
         this.playButton = _loc1_;
         if(_loc2_ && Boolean(this))
         {
         }
         addr97:
         return _loc1_;
      }
      
      public function __playButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.handlePlayClicked(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get headerLabel() : LocaLabel
      {
         return this._1166031975headerLabel;
      }
      
      public function set headerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1166031975headerLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1166031975headerLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainText() : LocaLabel
      {
         return this._8439162mainText;
      }
      
      public function set mainText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._8439162mainText;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._8439162mainText = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainText",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get playButton() : MultistateButton
      {
         return this._1097557894playButton;
      }
      
      public function set playButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1097557894playButton;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1097557894playButton = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playButton",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

