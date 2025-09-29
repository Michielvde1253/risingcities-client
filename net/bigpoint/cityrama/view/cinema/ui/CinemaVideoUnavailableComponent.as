package net.bigpoint.cityrama.view.cinema.ui
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.cinema.vo.CinemaLayerVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class CinemaVideoUnavailableComponent extends Group
   {
      private var _1166031975headerLabel:LocaLabel;
      
      private var _8439162mainText:LocaLabel;
      
      private var _110364485timer:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CinemaLayerVo;
      
      private var _isDirty:Boolean;
      
      public function CinemaVideoUnavailableComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr79);
            }
            addr72:
            this.mxmlContent = [this._CinemaVideoUnavailableComponent_BriskImageDynaLib1_c(),this._CinemaVideoUnavailableComponent_VGroup1_c()];
            §§goto(addr79);
         }
         this.width = 515;
         if(!(_loc2_ && _loc2_))
         {
            this.height = 240;
            if(_loc1_ || Boolean(this))
            {
            }
            addr79:
            return;
         }
         §§goto(addr72);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(this._data);
               if(_loc2_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(!(_loc1_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                     }
                     §§goto(addr64);
                  }
                  §§pop();
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(this._isDirty);
                     if(!(_loc1_ && _loc1_))
                     {
                        §§push(§§pop());
                     }
                     addr64:
                     if(§§pop())
                     {
                        if(!_loc1_)
                        {
                           this._isDirty = false;
                           if(_loc1_)
                           {
                           }
                           addr139:
                           this.headerLabel.text = this._data.headerText;
                           if(!_loc1_)
                           {
                              this.mainText.text = this._data.layerText;
                           }
                        }
                        addr121:
                        §§push(this.timer);
                        if(_loc2_)
                        {
                           §§push(this._data);
                           if(!_loc1_)
                           {
                              §§push(§§pop().availabilityTimer);
                              if(_loc2_ || _loc1_)
                              {
                                 §§push(§§pop() == null);
                                 if(!(_loc1_ && Boolean(this)))
                                 {
                                    §§push(!§§pop());
                                 }
                                 §§pop().visible = §§pop();
                                 if(_loc1_ && _loc1_)
                                 {
                                 }
                              }
                              addr131:
                              §§pop().data = §§pop();
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§goto(addr139);
                              }
                           }
                           addr130:
                           §§goto(addr131);
                           §§push(§§pop().availabilityTimer);
                        }
                        §§goto(addr130);
                        §§push(this._data);
                     }
                     return;
                  }
               }
               addr115:
               if(§§pop().availabilityTimer)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr139);
            }
            §§goto(addr121);
            §§push(this.timer);
         }
         §§goto(addr115);
         §§push(this._data);
      }
      
      public function set data(param1:CinemaLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._data = param1;
                  if(_loc2_)
                  {
                     this._isDirty = true;
                     if(!(_loc3_ && _loc3_))
                     {
                        invalidateProperties();
                     }
                  }
               }
            }
         }
      }
      
      private function _CinemaVideoUnavailableComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.dynaBmpSourceName = "bluepost_upselling";
         if(!_loc2_)
         {
            §§goto(addr42);
         }
         addr42:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CinemaVideoUnavailableComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = null;
         _loc1_ = new VGroup();
         if(_loc2_)
         {
            _loc1_.top = 44;
            if(!_loc3_)
            {
               _loc1_.bottom = 30;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.width = 340;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_)
                     {
                     }
                  }
                  addr74:
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.gap = 1;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr112);
                  }
               }
               _loc1_.mxmlContent = [this._CinemaVideoUnavailableComponent_Group2_c(),this._CinemaVideoUnavailableComponent_HGroup2_c(),this._CinemaVideoUnavailableComponent_TimerBarComponent1_i()];
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr112);
            }
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr112);
         }
         _loc1_.document = this;
         addr112:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
            }
         }
         return _loc1_;
      }
      
      private function _CinemaVideoUnavailableComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 40;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._CinemaVideoUnavailableComponent_BlueBarComponent1_c(),this._CinemaVideoUnavailableComponent_BriskImageDynaLib2_c(),this._CinemaVideoUnavailableComponent_HGroup1_c()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr68);
            }
         }
         _loc1_.document = this;
         addr68:
         return _loc1_;
      }
      
      private function _CinemaVideoUnavailableComponent_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr50);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _CinemaVideoUnavailableComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_rewardLayer";
            if(_loc2_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "icon_cinema";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _CinemaVideoUnavailableComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 70;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentHeight = 98;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
            }
            _loc1_.mxmlContent = [this._CinemaVideoUnavailableComponent_LocaLabel1_i()];
            §§goto(addr81);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || Boolean(this))
         {
            addr81:
            if(_loc2_ || Boolean(_loc1_))
            {
               addr100:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr100);
      }
      
      private function _CinemaVideoUnavailableComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "fieldInfoHeader";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc2_)
                  {
                  }
                  addr98:
                  BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
                  §§goto(addr104);
               }
               _loc1_.id = "headerLabel";
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               addr104:
               return _loc1_;
            }
            addr88:
            this.headerLabel = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr88);
         }
         §§goto(addr98);
      }
      
      private function _CinemaVideoUnavailableComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 100;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 85;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr91);
               }
               _loc1_.mxmlContent = [this._CinemaVideoUnavailableComponent_LocaLabel2_i()];
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr91);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr91);
            }
         }
         addr91:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CinemaVideoUnavailableComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "eventRuntime";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               addr49:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr54:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr70);
                  }
               }
               this.mainText = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr70);
            }
            BindingManager.executeBindings(this,"mainText",this.mainText);
            addr70:
            return _loc1_;
         }
         _loc1_.id = "mainText";
         if(!_loc2_)
         {
            §§goto(addr49);
         }
         §§goto(addr54);
      }
      
      private function _CinemaVideoUnavailableComponent_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!_loc3_)
         {
            _loc1_.width = 181;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.showBoostButton = false;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr83);
            }
            _loc1_.id = "timer";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr83);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr83);
         }
         addr83:
         this.timer = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"timer",this.timer);
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get headerLabel() : LocaLabel
      {
         return this._1166031975headerLabel;
      }
      
      public function set headerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1166031975headerLabel;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1166031975headerLabel = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get mainText() : LocaLabel
      {
         return this._8439162mainText;
      }
      
      public function set mainText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._8439162mainText;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._8439162mainText = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainText",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get timer() : TimerBarComponent
      {
         return this._110364485timer;
      }
      
      public function set timer(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._110364485timer;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timer",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._110364485timer = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
   }
}

