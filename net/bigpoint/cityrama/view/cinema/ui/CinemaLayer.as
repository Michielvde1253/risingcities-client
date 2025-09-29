package net.bigpoint.cityrama.view.cinema.ui
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.cinema.vo.CinemaLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.StepMarkerBarComponent;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class CinemaLayer extends PaperPopupWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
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
      
      private var _800887486flavourText:LocaLabel;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var _2110508920polaroidLabel:LocaLabel;
      
      private var _1893598809stepBar:StepMarkerBarComponent;
      
      private var _435503115videoAvailableContent:CinemaVideoAvailableComponent;
      
      private var _887948804videoUnAvailableContent:CinemaVideoUnavailableComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CinemaLayerVo;
      
      private var _isDirty:Boolean;
      
      public function CinemaLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.styleName = "cinema";
                  if(!(_loc2_ && _loc2_))
                  {
                     this.showBackButton = false;
                     if(_loc1_ || Boolean(this))
                     {
                        this.width = 785;
                        if(!(_loc2_ && Boolean(this)))
                        {
                           this.height = 430;
                           if(_loc1_)
                           {
                           }
                        }
                     }
                  }
               }
               addr100:
               this.addEventListener("creationComplete",this.___CinemaLayer_PaperPopupWindow1_creationComplete);
            }
            §§goto(addr105);
         }
         this.mxmlContentFactory = new DeferredInstanceFromFunction(this._CinemaLayer_Array1_c);
         if(_loc1_ || _loc2_)
         {
            §§goto(addr100);
         }
         addr105:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && _loc3_))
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
         if(!(_loc2_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            title = LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.title.capital");
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.commitProperties();
            if(_loc3_)
            {
               §§push(this._data);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(_loc3_ || _loc2_)
                  {
                     if(§§pop())
                     {
                        addr180:
                        if(!(_loc2_ && _loc1_))
                        {
                           §§pop();
                           if(_loc3_)
                           {
                              §§push(this._isDirty);
                              if(!_loc2_)
                              {
                                 §§push(§§pop());
                                 if(_loc2_)
                                 {
                                 }
                              }
                           }
                           addr64:
                           this.flavourText.text = this._data.flavourText;
                           if(_loc3_)
                           {
                              this.polaroidLabel.text = this._data.polaroidText;
                              if(_loc2_ && Boolean(this))
                              {
                              }
                              §§goto(addr201);
                           }
                           §§push(this._data);
                        }
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              addr185:
                              this.videoAvailableContent.data = this._data;
                              addr183:
                              if(_loc2_ && _loc3_)
                              {
                              }
                           }
                        }
                        else
                        {
                           addr198:
                           this.videoUnAvailableContent.data = this._data;
                        }
                        §§goto(addr201);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        this._isDirty = false;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr64);
                     }
                     addr113:
                     §§push(this.videoAvailableContent);
                     if(_loc3_ || _loc2_)
                     {
                        §§pop().includeInLayout = this.videoAvailableContent.visible = this._data.videoAvailable;
                        if(_loc2_ && _loc3_)
                        {
                        }
                        §§goto(addr183);
                     }
                     §§goto(addr185);
                  }
                  §§goto(addr201);
               }
               §§goto(addr180);
               §§push(§§pop().videoAvailable);
            }
            this.polaroidImage.briskDynaVo = this._data.polaroidGfx;
            if(_loc3_ || _loc2_)
            {
               this.stepBar.data = this._data.stepMarkerData;
               if(_loc3_)
               {
               }
               §§goto(addr185);
            }
            §§goto(addr113);
         }
         §§push(this.videoUnAvailableContent);
         if(_loc3_)
         {
            §§push(this.videoUnAvailableContent);
            §§push(this._data.videoAvailable);
            if(_loc3_ || Boolean(this))
            {
               §§push(!§§pop());
            }
            var _loc1_:*;
            §§pop().visible = _loc1_ = §§pop();
            §§pop().includeInLayout = _loc1_;
            if(_loc3_ || _loc1_)
            {
               §§goto(addr64);
            }
            addr201:
            return;
         }
         §§goto(addr198);
      }
      
      public function set data(param1:CinemaLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._data = param1;
                  if(!(_loc2_ && _loc3_))
                  {
                     this._isDirty = true;
                     if(_loc3_)
                     {
                     }
                  }
                  invalidateProperties();
               }
            }
         }
      }
      
      private function _CinemaLayer_Array1_c() : Array
      {
         return [this._CinemaLayer_Group1_c()];
      }
      
      private function _CinemaLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.top = 26;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.bottom = 12;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._CinemaLayer_HGroup1_c(),this._CinemaLayer_HGroup4_c()];
                  if(_loc3_)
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
            §§goto(addr86);
         }
         _loc1_.document = this;
         addr86:
         return _loc1_;
      }
      
      private function _CinemaLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 95;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.top = 60;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                     }
                     addr74:
                     _loc1_.mxmlContent = [this._CinemaLayer_Group2_c(),this._CinemaLayer_Group3_c(),this._CinemaLayer_Group6_c()];
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr90);
            }
            _loc1_.gap = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr74);
            }
            §§goto(addr90);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr90);
            }
         }
         addr90:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CinemaLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 10;
            if(!_loc2_)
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
         return _loc1_;
      }
      
      private function _CinemaLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._CinemaLayer_Group4_c(),this._CinemaLayer_Group5_c(),this._CinemaLayer_BriskMCDynaLib1_c()];
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr64);
            }
         }
         addr64:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CinemaLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 78;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr63:
               _loc1_.mxmlContent = [this._CinemaLayer_StickyNoteComponent1_c(),this._CinemaLayer_HGroup2_c()];
               if(!(_loc3_ && Boolean(this)))
               {
                  addr77:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            _loc1_.top = 225;
            if(_loc2_)
            {
               _loc1_.width = 185;
               if(_loc2_)
               {
                  §§goto(addr63);
               }
            }
            §§goto(addr77);
         }
         return _loc1_;
      }
      
      private function _CinemaLayer_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _CinemaLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 88;
            if(_loc2_ || _loc2_)
            {
               _loc1_.bottom = 20;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = 25;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr113);
               }
               §§goto(addr100);
            }
            _loc1_.mxmlContent = [this._CinemaLayer_LocaLabel1_i()];
            if(_loc2_ || Boolean(this))
            {
               addr100:
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr113);
            }
         }
         _loc1_.document = this;
         addr113:
         return _loc1_;
      }
      
      private function _CinemaLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "eventRuntime";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!_loc2_)
                  {
                     _loc1_.id = "polaroidLabel";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr79);
                     }
                  }
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr79);
                  }
               }
            }
         }
         BindingManager.executeBindings(this,"polaroidLabel",this.polaroidLabel);
         addr79:
         this.polaroidLabel = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _CinemaLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
            }
            §§goto(addr57);
         }
         _loc1_.top = 15;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._CinemaLayer_BriskImageDynaLib1_c(),this._CinemaLayer_BriskImageDynaLib2_i()];
            if(!_loc3_)
            {
               §§goto(addr57);
            }
         }
         addr57:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CinemaLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_polaroidframe";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc3_)
               {
               }
               addr53:
               _loc1_.verticalCenter = 0;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr68);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr68);
               }
            }
            addr68:
            _loc1_.document = this;
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
         }
         §§goto(addr53);
      }
      
      private function _CinemaLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_rewardLayer";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "polaroid_cinema_available";
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = -1;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.verticalCenter = -1;
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.id = "polaroidImage";
               if(_loc3_)
               {
               }
               addr79:
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr89:
                  this.polaroidImage = _loc1_;
                  if(!_loc2_)
                  {
                     BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr79);
               }
            }
            §§goto(addr89);
         }
         return _loc1_;
      }
      
      private function _CinemaLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.top = 5;
                     if(_loc3_)
                     {
                     }
                  }
                  addr68:
                  _loc1_.document = this;
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr68);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CinemaLayer_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 532;
            if(_loc2_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.mxmlContent = [this._CinemaLayer_CinemaVideoAvailableComponent1_i(),this._CinemaLayer_CinemaVideoUnavailableComponent1_i(),this._CinemaLayer_StickyNoteComponent2_c(),this._CinemaLayer_HGroup3_c()];
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr67);
               }
            }
         }
         addr67:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CinemaLayer_CinemaVideoAvailableComponent1_i() : CinemaVideoAvailableComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CinemaVideoAvailableComponent = new CinemaVideoAvailableComponent();
         if(!_loc2_)
         {
            _loc1_.top = 54;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.includeInLayout = false;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr89:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     addr94:
                     this.videoAvailableContent = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"videoAvailableContent",this.videoAvailableContent);
               }
               addr72:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr94);
            }
            §§goto(addr105);
         }
         _loc1_.visible = false;
         if(!_loc2_)
         {
            _loc1_.id = "videoAvailableContent";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr72);
            }
         }
         addr105:
         return _loc1_;
      }
      
      private function _CinemaLayer_CinemaVideoUnavailableComponent1_i() : CinemaVideoUnavailableComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CinemaVideoUnavailableComponent = new CinemaVideoUnavailableComponent();
         if(_loc3_)
         {
            _loc1_.top = 54;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.includeInLayout = false;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.visible = false;
                     if(_loc3_)
                     {
                        _loc1_.id = "videoUnAvailableContent";
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     addr89:
                     this.videoUnAvailableContent = _loc1_;
                     if(_loc3_)
                     {
                        addr94:
                        BindingManager.executeBindings(this,"videoUnAvailableContent",this.videoUnAvailableContent);
                     }
                  }
                  addr79:
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr89);
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr100);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr79);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _CinemaLayer_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_)
         {
            _loc1_.height = 90;
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
            }
            addr63:
            _loc1_.document = this;
            §§goto(addr66);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            addr66:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _CinemaLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 90;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.height = 54;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr108);
            }
            _loc1_.top = 18;
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr93:
               _loc1_.mxmlContent = [this._CinemaLayer_StepMarkerBarComponent1_i()];
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr108);
               }
            }
            _loc1_.document = this;
            §§goto(addr108);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr93);
         }
         addr108:
         return _loc1_;
      }
      
      private function _CinemaLayer_StepMarkerBarComponent1_i() : StepMarkerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StepMarkerBarComponent = new StepMarkerBarComponent();
         if(_loc3_)
         {
            _loc1_.addMouseListener = false;
            if(_loc3_)
            {
               _loc1_.percentWidth = 90;
               if(!_loc2_)
               {
                  _loc1_.id = "stepBar";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr64:
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr64);
               }
               §§goto(addr79);
            }
         }
         this.stepBar = _loc1_;
         if(_loc3_)
         {
            §§goto(addr79);
         }
         addr79:
         BindingManager.executeBindings(this,"stepBar",this.stepBar);
         return _loc1_;
      }
      
      private function _CinemaLayer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && _loc3_))
         {
            addr41:
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 103;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._CinemaLayer_Group7_c()];
                  addr51:
                  if(_loc2_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
            }
            return _loc1_;
         }
         §§goto(addr51);
      }
      
      private function _CinemaLayer_Group7_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 740;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._CinemaLayer_BriskImageDynaLib3_c(),this._CinemaLayer_HGroup5_c(),this._CinemaLayer_BriskImageDynaLib4_c()];
            if(_loc2_)
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               addr69:
               _loc1_.document = this;
               §§goto(addr72);
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _CinemaLayer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "bubble-top";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr61);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _CinemaLayer_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 88;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.height = 60;
               if(!_loc3_)
               {
                  _loc1_.top = 8;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr88);
                  }
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr88);
               }
            }
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr88);
            }
            §§goto(addr100);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr100:
               _loc1_.document = this;
               §§goto(addr88);
            }
         }
         addr88:
         _loc1_.mxmlContent = [this._CinemaLayer_LocaLabel2_i()];
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _CinemaLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.id = "flavourText";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr74:
                     this.flavourText = _loc1_;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr90);
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr74);
         }
         addr84:
         BindingManager.executeBindings(this,"flavourText",this.flavourText);
         addr90:
         return _loc1_;
      }
      
      private function _CinemaLayer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
            }
            §§goto(addr76);
         }
         _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
         if(!_loc3_)
         {
            _loc1_.top = -4;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.left = 4;
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr76:
         return _loc1_;
      }
      
      public function ___CinemaLayer_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._800887486flavourText = param1;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidImage() : BriskImageDynaLib
      {
         return this._2112922897polaroidImage;
      }
      
      public function set polaroidImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2112922897polaroidImage;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._2112922897polaroidImage = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidImage",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidLabel() : LocaLabel
      {
         return this._2110508920polaroidLabel;
      }
      
      public function set polaroidLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2110508920polaroidLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2110508920polaroidLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidLabel",_loc2_,param1));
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
      public function get stepBar() : StepMarkerBarComponent
      {
         return this._1893598809stepBar;
      }
      
      public function set stepBar(param1:StepMarkerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1893598809stepBar;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1893598809stepBar = param1;
                  if(_loc3_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepBar",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get videoAvailableContent() : CinemaVideoAvailableComponent
      {
         return this._435503115videoAvailableContent;
      }
      
      public function set videoAvailableContent(param1:CinemaVideoAvailableComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._435503115videoAvailableContent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"videoAvailableContent",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._435503115videoAvailableContent = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr48);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get videoUnAvailableContent() : CinemaVideoUnavailableComponent
      {
         return this._887948804videoUnAvailableContent;
      }
      
      public function set videoUnAvailableContent(param1:CinemaVideoUnavailableComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._887948804videoUnAvailableContent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"videoUnAvailableContent",_loc2_,param1));
            }
            §§goto(addr77);
         }
         this._887948804videoUnAvailableContent = param1;
         if(_loc3_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            addr77:
            return;
         }
         §§goto(addr69);
      }
   }
}

