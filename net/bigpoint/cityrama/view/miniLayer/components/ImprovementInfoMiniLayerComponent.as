package net.bigpoint.cityrama.view.miniLayer.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementInfoMiniLayerComponentVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.TimerDisplayComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.primitives.Rect;
   
   public class ImprovementInfoMiniLayerComponent extends Group
   {
      public static const IMPROVEMENT_OVER:String = "IMPROVEMENT_OVER";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         IMPROVEMENT_OVER = "IMPROVEMENT_OVER";
         if(_loc1_)
         {
         }
         §§goto(addr28);
      }
      
      public static const IMPROVEMENT_OUT:String = "IMPROVEMENT_OUT";
      
      addr28:
      
      private var _358730216deleteImg:BriskImageDynaLib;
      
      private var _197464874improvement:BriskImageDynaLib;
      
      private var _417625436improvementBackground:BriskImageDynaLib;
      
      private var _927640467improvementBadge:BriskImageDynaLib;
      
      private var _922505399improvementGroup:Group;
      
      private var _1215755049nameLabel:LocaLabel;
      
      private var _1211893293smallLabel:LocaLabel;
      
      private var _431284669timerDisplay:TimerDisplayComponent;
      
      private var _801236846timerProgress:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementInfoMiniLayerComponentVo;
      
      private var _isDirty:Boolean;
      
      public function ImprovementInfoMiniLayerComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr62);
         }
         mx_internal::_document = this;
         if(_loc1_)
         {
            this.width = 410;
            if(!(_loc2_ && _loc1_))
            {
               this.height = 154;
               if(_loc1_)
               {
               }
            }
            §§goto(addr62);
         }
         this.mxmlContent = [this._ImprovementInfoMiniLayerComponent_StickyNoteComponent1_c()];
         addr62:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.commitProperties();
            if(!_loc3_)
            {
               §§push(this._data);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§pop();
                           if(_loc2_ || _loc2_)
                           {
                              §§push(this._isDirty);
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr267);
                        }
                        §§push(§§pop());
                        if(_loc2_)
                        {
                        }
                        §§goto(addr234);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        this._isDirty = false;
                        if(!_loc3_)
                        {
                           this.smallLabel.text = this._data.smallLabelText;
                           if(_loc2_ || Boolean(this))
                           {
                              this.improvementBackground.briskDynaVo = this._data.improvementBackground;
                              if(_loc2_ || _loc3_)
                              {
                                 §§push(this.improvement);
                                 if(_loc2_)
                                 {
                                    §§pop().briskDynaVo = this._data.improvementGfx;
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                 }
                                 §§goto(addr246);
                              }
                              this.improvementBadge.briskDynaVo = this._data.improvementBadge;
                              if(_loc2_)
                              {
                                 this.nameLabel.text = this._data.name;
                                 if(_loc2_ || _loc3_)
                                 {
                                 }
                                 §§goto(addr255);
                              }
                              addr191:
                              §§push(this.timerDisplay);
                              if(_loc2_)
                              {
                                 §§pop().visible = this.timerDisplay.includeInLayout = this._data.showTimerDisplay;
                                 if(_loc3_ && _loc2_)
                                 {
                                 }
                                 addr233:
                                 addr234:
                                 if(§§pop())
                                 {
                                    if(!_loc3_)
                                    {
                                       addr246:
                                       this.improvement.alpha = 0.7;
                                       if(_loc2_ || _loc2_)
                                       {
                                          addr255:
                                          TweenMax.to(this.improvement,0,{"colorMatrixFilter":{
                                             "amount":1,
                                             "saturation":0
                                          }});
                                       }
                                    }
                                 }
                                 addr267:
                                 return;
                                 §§push(this._data.showDelete);
                              }
                              §§pop().setData(this._data.timerDisplayVo);
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                           §§push(this.timerProgress);
                           if(_loc2_)
                           {
                              §§push(this.timerProgress);
                              §§push(this._data.showTimerDisplay);
                              if(_loc2_)
                              {
                                 §§push(!§§pop());
                              }
                              var _loc1_:*;
                              §§pop().includeInLayout = _loc1_ = §§pop();
                              §§pop().visible = _loc1_;
                              if(_loc2_)
                              {
                                 §§push(this._data);
                                 if(_loc2_)
                                 {
                                 }
                                 §§goto(addr233);
                              }
                              §§goto(addr255);
                           }
                           addr205:
                           §§pop().data = this._data.harvestProgressVo;
                           if(_loc2_)
                           {
                           }
                           §§goto(addr255);
                        }
                     }
                     addr189:
                     §§goto(addr191);
                     §§push(this.timerDisplay);
                  }
                  §§goto(addr267);
               }
               §§push(§§pop().showTimerDisplay);
               if(_loc2_ || _loc1_)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr189);
                     }
                     §§goto(addr233);
                  }
                  else
                  {
                     §§goto(addr205);
                     §§push(this.timerProgress);
                  }
                  §§goto(addr255);
               }
               §§goto(addr234);
            }
         }
         this.deleteImg.includeInLayout = this.deleteImg.visible = this._data.showDelete;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr233);
         }
         §§goto(addr267);
      }
      
      private function handleImproMouseOver() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event(IMPROVEMENT_OVER,true));
         }
      }
      
      private function handleImproMouseOut() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event(IMPROVEMENT_OUT,true));
         }
      }
      
      public function set data(param1:ImprovementInfoMiniLayerComponentVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!_loc3_)
               {
                  this._data = param1;
                  if(_loc2_)
                  {
                     this._isDirty = true;
                  }
               }
            }
         }
      }
      
      private function _ImprovementInfoMiniLayerComponent_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 410;
            if(!_loc3_)
            {
               _loc1_.height = 154;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ImprovementInfoMiniLayerComponent_Array2_c);
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_Array2_c() : Array
      {
         return [this._ImprovementInfoMiniLayerComponent_HGroup1_c()];
      }
      
      private function _ImprovementInfoMiniLayerComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "top";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(this))
               {
               }
               addr61:
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
               }
               §§goto(addr92);
            }
            §§goto(addr73);
         }
         _loc1_.percentWidth = 100;
         if(!_loc3_)
         {
            _loc1_.gap = 20;
            if(_loc2_)
            {
            }
            addr73:
            _loc1_.mxmlContent = [this._ImprovementInfoMiniLayerComponent_VGroup1_c(),this._ImprovementInfoMiniLayerComponent_VGroup2_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr92);
                  }
               }
            }
            addr92:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr61);
      }
      
      private function _ImprovementInfoMiniLayerComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalAlign = "top";
            if(_loc2_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.mxmlContent = [this._ImprovementInfoMiniLayerComponent_Group2_i(),this._ImprovementInfoMiniLayerComponent_Group3_c()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr63);
               }
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ImprovementInfoMiniLayerComponent_BriskImageDynaLib1_i(),this._ImprovementInfoMiniLayerComponent_HGroup2_c(),this._ImprovementInfoMiniLayerComponent_BriskImageDynaLib3_i(),this._ImprovementInfoMiniLayerComponent_BriskImageDynaLib4_i()];
            if(_loc3_ || _loc3_)
            {
               _loc1_.addEventListener("mouseOver",this.__improvementGroup_mouseOver);
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.addEventListener("mouseOut",this.__improvementGroup_mouseOut);
                  if(_loc3_)
                  {
                     _loc1_.id = "improvementGroup";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr91);
                  }
               }
               addr74:
               _loc1_.document = this;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr91);
            }
            BindingManager.executeBindings(this,"improvementGroup",this.improvementGroup);
            §§goto(addr91);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr74);
            }
            §§goto(addr91);
         }
         addr91:
         this.improvementGroup = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "hip_cardboard_small";
               if(!_loc3_)
               {
                  _loc1_.id = "improvementBackground";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     this.improvementBackground = _loc1_;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            BindingManager.executeBindings(this,"improvementBackground",this.improvementBackground);
         }
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.height = 118;
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         _loc1_.width = 118;
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc3_)
            {
               addr47:
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  addr59:
                  _loc1_.mxmlContent = [this._ImprovementInfoMiniLayerComponent_BriskImageDynaLib2_i()];
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr79);
               }
               _loc1_.document = this;
               addr79:
               return _loc1_;
            }
         }
         §§goto(addr59);
      }
      
      private function _ImprovementInfoMiniLayerComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.id = "improvement";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.improvement = _loc1_;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr69:
                  BindingManager.executeBindings(this,"improvement",this.improvement);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr59);
         }
         §§goto(addr69);
      }
      
      private function _ImprovementInfoMiniLayerComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.left = 3;
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "hip_badge_common_small";
            if(!_loc2_)
            {
               _loc1_.id = "improvementBadge";
               if(_loc2_)
               {
               }
               §§goto(addr84);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr84);
               }
            }
         }
         addr74:
         this.improvementBadge = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            addr84:
            BindingManager.executeBindings(this,"improvementBadge",this.improvementBadge);
         }
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "delete_indicator";
               if(!_loc3_)
               {
                  _loc1_.right = -6;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.top = -6;
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.id = "deleteImg";
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr98:
               BindingManager.executeBindings(this,"deleteImg",this.deleteImg);
            }
            §§goto(addr104);
         }
         this.deleteImg = _loc1_;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr98);
         }
         addr104:
         return _loc1_;
      }
      
      public function __improvementGroup_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.handleImproMouseOver();
         }
      }
      
      public function __improvementGroup_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.handleImproMouseOut();
         }
      }
      
      private function _ImprovementInfoMiniLayerComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 8;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 230;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               _loc1_.mxmlContent = [this._ImprovementInfoMiniLayerComponent_Group4_c(),this._ImprovementInfoMiniLayerComponent_LocaLabel2_i(),this._ImprovementInfoMiniLayerComponent_TimerDisplayComponent1_i(),this._ImprovementInfoMiniLayerComponent_TimerBarComponent1_i()];
               §§goto(addr66);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.gap = 8;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr66);
            }
            _loc1_.paddingTop = 8;
            if(_loc2_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ImprovementInfoMiniLayerComponent_Rect1_c(),this._ImprovementInfoMiniLayerComponent_HGroup3_c()];
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(_loc3_)
         {
            _loc1_.width = 218;
            if(_loc3_ || _loc2_)
            {
               _loc1_.bottomLeftRadiusX = 10;
               if(_loc3_)
               {
                  _loc1_.bottomLeftRadiusY = 30;
                  if(!_loc2_)
                  {
                     _loc1_.bottomRightRadiusX = 10;
                     if(_loc3_)
                     {
                     }
                     _loc1_.topLeftRadiusX = 10;
                     addr50:
                     if(!_loc2_)
                     {
                        _loc1_.topLeftRadiusY = 30;
                        if(_loc2_ && _loc3_)
                        {
                        }
                        addr120:
                        _loc1_.initialized(this,null);
                        §§goto(addr124);
                     }
                  }
               }
               _loc1_.topRightRadiusX = 10;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.topRightRadiusY = 30;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.height = 40;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr124:
                     return _loc1_;
                  }
                  addr114:
                  _loc1_.fill = this._ImprovementInfoMiniLayerComponent_RadialGradient1_c();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr120);
               }
            }
            _loc1_.minHeight = 40;
            if(!_loc2_)
            {
               §§goto(addr114);
            }
            §§goto(addr120);
         }
         _loc1_.bottomRightRadiusY = 30;
         if(_loc3_)
         {
            §§goto(addr50);
         }
         §§goto(addr114);
      }
      
      private function _ImprovementInfoMiniLayerComponent_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RadialGradient = new RadialGradient();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.entries = [this._ImprovementInfoMiniLayerComponent_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.color = 165328;
            if(_loc3_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.ratio = 0.5;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr46);
         }
         addr46:
         _loc1_.alpha = 0.45;
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 40;
            if(!_loc2_)
            {
               _loc1_.width = 218;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr71:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     addr81:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr84);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               addr84:
               return _loc1_;
            }
            §§goto(addr71);
         }
         _loc1_.mxmlContent = [this._ImprovementInfoMiniLayerComponent_LocaLabel1_i()];
         if(_loc3_)
         {
            §§goto(addr71);
         }
         §§goto(addr81);
      }
      
      private function _ImprovementInfoMiniLayerComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.percentWidth = 90;
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr64);
            }
            _loc1_.styleName = "infoLayerTitle";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "nameLabel";
               if(!_loc2_)
               {
                  addr64:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr85);
                  }
                  this.nameLabel = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
            §§goto(addr64);
         }
         BindingManager.executeBindings(this,"nameLabel",this.nameLabel);
         addr85:
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(!_loc2_)
            {
               _loc1_.maxWidth = 218;
               if(!_loc2_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc2_)
                  {
                  }
                  addr74:
                  this.smallLabel = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr85);
               }
               addr47:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr64);
                  }
               }
               §§goto(addr74);
            }
            BindingManager.executeBindings(this,"smallLabel",this.smallLabel);
            §§goto(addr74);
         }
         _loc1_.id = "smallLabel";
         if(!_loc2_)
         {
            §§goto(addr47);
         }
         addr64:
         _loc1_.document = this;
         if(_loc2_ && Boolean(this))
         {
         }
         addr85:
         return _loc1_;
      }
      
      private function _ImprovementInfoMiniLayerComponent_TimerDisplayComponent1_i() : TimerDisplayComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerDisplayComponent = new TimerDisplayComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.includeInLayout = false;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.visible = false;
               if(_loc2_)
               {
               }
               addr69:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr79:
                  this.timerDisplay = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"timerDisplay",this.timerDisplay);
            }
            return _loc1_;
         }
         _loc1_.id = "timerDisplay";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr69);
            }
         }
         §§goto(addr79);
      }
      
      private function _ImprovementInfoMiniLayerComponent_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!_loc2_)
         {
            _loc1_.showBoostButton = false;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.width = 181;
               if(_loc3_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.visible = false;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr89:
                     this.timerProgress = _loc1_;
                     if(!(_loc2_ && _loc3_))
                     {
                        BindingManager.executeBindings(this,"timerProgress",this.timerProgress);
                     }
                     §§goto(addr105);
                  }
               }
            }
            _loc1_.revertFlow = true;
            if(!_loc2_)
            {
               _loc1_.id = "timerProgress";
               if(_loc3_)
               {
               }
            }
            §§goto(addr105);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            addr105:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      [Bindable(event="propertyChange")]
      public function get deleteImg() : BriskImageDynaLib
      {
         return this._358730216deleteImg;
      }
      
      public function set deleteImg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._358730216deleteImg;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._358730216deleteImg = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"deleteImg",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvement() : BriskImageDynaLib
      {
         return this._197464874improvement;
      }
      
      public function set improvement(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._197464874improvement;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._197464874improvement = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvement",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementBackground() : BriskImageDynaLib
      {
         return this._417625436improvementBackground;
      }
      
      public function set improvementBackground(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._417625436improvementBackground;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._417625436improvementBackground = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementBackground",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementBadge() : BriskImageDynaLib
      {
         return this._927640467improvementBadge;
      }
      
      public function set improvementBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._927640467improvementBadge;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._927640467improvementBadge = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementBadge",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementGroup() : Group
      {
         return this._922505399improvementGroup;
      }
      
      public function set improvementGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._922505399improvementGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._922505399improvementGroup = param1;
                  if(_loc4_)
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementGroup",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get nameLabel() : LocaLabel
      {
         return this._1215755049nameLabel;
      }
      
      public function set nameLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1215755049nameLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1215755049nameLabel = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameLabel",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get smallLabel() : LocaLabel
      {
         return this._1211893293smallLabel;
      }
      
      public function set smallLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1211893293smallLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1211893293smallLabel = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"smallLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get timerDisplay() : TimerDisplayComponent
      {
         return this._431284669timerDisplay;
      }
      
      public function set timerDisplay(param1:TimerDisplayComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._431284669timerDisplay;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerDisplay",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._431284669timerDisplay = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get timerProgress() : TimerBarComponent
      {
         return this._801236846timerProgress;
      }
      
      public function set timerProgress(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._801236846timerProgress;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._801236846timerProgress = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerProgress",_loc2_,param1));
         addr67:
      }
   }
}

