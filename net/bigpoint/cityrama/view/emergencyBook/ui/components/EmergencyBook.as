package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencySuccessBarVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyTimerProggressVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyZoneLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.emergencyBook.ui.skins.EmergencySuccessBarSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class EmergencyBook extends PaperPopupWindow
   {
      public static const NEXT:String = "next";
      
      public static const SELECT:String = "select";
      
      public static const START:String = "start";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NEXT = "next";
         if(!_loc1_)
         {
            SELECT = "select";
            if(_loc2_)
            {
               START = "start";
               if(_loc1_ && _loc2_)
               {
               }
            }
            §§goto(addr69);
         }
      }
      
      private static var _skinParts:Object = {
         "moveArea":false,
         "closeButton":false,
         "controlBarGroup":false,
         "contentGroup":false,
         "backButton":false,
         "tabBar":false,
         "sideMenu":false,
         "titleDisplay":false
      };
      
      addr69:
      
      private var _163334105bubbleText:LocaLabel;
      
      private var _400476409buildingImage:BriskImageDynaLib;
      
      private var _389389280contentLeft:HGroup;
      
      private var _1038378667emergencyImageTop:BriskImageDynaLib;
      
      private var _1260772300emergencyTimer:EmergencyProggresTimerComponent;
      
      private var _1464992284imageGroup:Group;
      
      private var _1749722107nextButton:MultistateButton;
      
      private var _1555143502selectButton:MultistateButton;
      
      private var _905683178sideContainer:Group;
      
      private var _1943111220startButton:MultistateButton;
      
      private var _159927757successBarComponent:EmergencySuccessBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:EmergencyZoneLayerVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function EmergencyBook()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || Boolean(this))
               {
                  this.showBackButton = false;
                  if(!(_loc2_ && _loc2_))
                  {
                     this.width = 785;
                     if(!_loc2_)
                     {
                        this.height = 430;
                        if(_loc1_ || Boolean(this))
                        {
                        }
                     }
                     addr82:
                     this.mxmlContentFactory = new DeferredInstanceFromFunction(this._EmergencyBook_Array1_c);
                     if(_loc1_ || _loc1_)
                     {
                     }
                  }
                  §§goto(addr100);
               }
            }
            this.styleName = "emergency";
            if(!_loc2_)
            {
               §§goto(addr82);
            }
         }
         this.addEventListener("creationComplete",this.___EmergencyBook_PaperPopupWindow1_creationComplete);
         addr100:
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
            }
            §§goto(addr44);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr44:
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
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:EmergencyTimerProggressVo = null;
         if(!_loc2_)
         {
            super.commitProperties();
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr157);
            }
         }
         _loc1_ = new EmergencyTimerProggressVo();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.currentTime = this._data.timerData.currentTime;
            if(!_loc2_)
            {
               _loc1_.startTime = this._data.timerData.startTime;
               if(_loc2_)
               {
               }
               §§goto(addr153);
            }
         }
         _loc1_.targetTime = this._data.timerData.targetTime;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.cycleLength = this._data.timerData.cycleLength;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr153:
               this.emergencyTimer.data = _loc1_;
               §§goto(addr157);
            }
         }
         addr157:
         if(this._dataIsDirty)
         {
            if(!(_loc2_ && _loc2_))
            {
               this._dataIsDirty = false;
               if(_loc3_)
               {
                  this.bubbleText.text = this._data.flavourText;
                  if(!(_loc2_ && _loc2_))
                  {
                     addr89:
                     §§push(this.buildingImage);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(this._data);
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(§§pop().buildingImage);
                           if(!_loc2_)
                           {
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc3_)
                              {
                              }
                           }
                           addr92:
                           §§pop().dynaLibName = §§pop();
                        }
                        addr91:
                        §§goto(addr92);
                        §§push(§§pop().buildingLib);
                     }
                     §§goto(addr91);
                     §§push(this._data);
                  }
               }
            }
            §§goto(addr89);
            §§push(this.buildingImage);
         }
      }
      
      public function set successProgress(param1:EmergencySuccessBarVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.successBarComponent.data = param1;
         }
      }
      
      public function get successProggress() : EmergencySuccessBarVo
      {
         return this.successBarComponent.data;
      }
      
      public function set data(param1:EmergencyZoneLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(!_loc3_)
               {
                  this._data = param1;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr50:
                  invalidateProperties();
               }
               this._dataIsDirty = true;
               if(!_loc3_)
               {
                  §§goto(addr50);
               }
            }
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            backButton.left = 30;
            if(_loc3_ || Boolean(this))
            {
               title = ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.title"));
               if(!(_loc2_ && _loc3_))
               {
                  this.nextButton.label = ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.nextButtonLabel"));
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr122);
               }
            }
            this.startButton.label = ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.startButtonLabel"));
            if(!_loc2_)
            {
               this.selectButton.label = ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.selectButtonLabel"));
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr122);
         }
         this.successBarComponent.label = ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.maxchange"));
         addr122:
      }
      
      private function handleNextClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event(NEXT));
         }
      }
      
      private function handleStartClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event(START));
         }
      }
      
      private function handleSelectClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            dispatchEvent(new Event(SELECT));
         }
      }
      
      public function startButtonMode() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.selectButton.visible = this.selectButton.includeInLayout = false;
            if(_loc2_)
            {
            }
            §§goto(addr61);
         }
         this.startButton.visible = this.startButton.includeInLayout = true;
         if(_loc3_)
         {
            §§goto(addr61);
         }
         addr61:
         this.nextButton.visible = this.nextButton.includeInLayout = false;
      }
      
      public function selectButtonMode() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.selectButton.visible = this.selectButton.includeInLayout = true;
            if(_loc3_)
            {
            }
            §§goto(addr71);
         }
         this.startButton.visible = this.startButton.includeInLayout = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.nextButton.visible = this.nextButton.includeInLayout = false;
         }
         addr71:
      }
      
      public function nextButtonMode() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.selectButton.visible = this.selectButton.includeInLayout = false;
            if(!(_loc2_ && _loc3_))
            {
               this.startButton.visible = this.startButton.includeInLayout = false;
               if(_loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this.nextButton.visible = this.nextButton.includeInLayout = true;
         addr72:
      }
      
      public function selectEnabled() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.selectButton.enabled = true;
         }
      }
      
      public function selectDisabled() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.selectButton.enabled = false;
         }
      }
      
      public function startEnabled() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.startButton.enabled = true;
         }
      }
      
      public function startDisabled() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this.startButton.enabled = false;
         }
      }
      
      public function nextEnabled() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.nextButton.enabled = true;
         }
      }
      
      public function nextDisabled() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.nextButton.enabled = false;
         }
      }
      
      private function _EmergencyBook_Array1_c() : Array
      {
         return [this._EmergencyBook_BriskImageDynaLib1_c(),this._EmergencyBook_Group1_c()];
      }
      
      private function _EmergencyBook_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_bg_quadrillepaper";
               if(_loc3_)
               {
               }
               §§goto(addr73);
            }
         }
         _loc1_.top = 20;
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 522;
            if(_loc3_)
            {
            }
            §§goto(addr78);
         }
         _loc1_.height = 371;
         if(_loc2_)
         {
            _loc1_.left = 0;
            if(!_loc3_)
            {
               addr73:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr78:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr78);
      }
      
      private function _EmergencyBook_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._EmergencyBook_HGroup1_c(),this._EmergencyBook_Group6_i(),this._EmergencyBook_Group7_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _EmergencyBook_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.gap = 0;
               if(_loc2_)
               {
               }
               addr77:
               _loc1_.document = this;
            }
            §§goto(addr80);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.top = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._EmergencyBook_Group2_c(),this._EmergencyBook_Group3_c()];
               if(_loc2_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr77);
            }
         }
         addr80:
         return _loc1_;
      }
      
      private function _EmergencyBook_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 530;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._EmergencyBook_VGroup1_c()];
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr66:
                  _loc1_.document = this;
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr66);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyBook_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.bottom = 2;
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               addr93:
               _loc1_.document = this;
               §§goto(addr74);
            }
         }
         addr74:
         _loc1_.mxmlContent = [this._EmergencyBook_HGroup2_i(),this._EmergencyBook_EmergencySuccessBarComponent1_i()];
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _EmergencyBook_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.paddingLeft = 10;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr67);
            }
            _loc1_.paddingRight = 20;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr67);
            }
            §§goto(addr72);
         }
         BindingManager.executeBindings(this,"contentLeft",this.contentLeft);
         addr67:
         _loc1_.id = "contentLeft";
         if(_loc3_)
         {
            addr72:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            this.contentLeft = _loc1_;
            if(_loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyBook_EmergencySuccessBarComponent1_i() : EmergencySuccessBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:EmergencySuccessBarComponent = new EmergencySuccessBarComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.styleName = "emergency";
               if(_loc2_)
               {
                  _loc1_.setStyle("skinClass",EmergencySuccessBarSkin);
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "successBarComponent";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr85);
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr69:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr74:
                  this.successBarComponent = _loc1_;
                  if(!_loc3_)
                  {
                     addr79:
                     BindingManager.executeBindings(this,"successBarComponent",this.successBarComponent);
                     §§goto(addr85);
                  }
               }
               §§goto(addr85);
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _EmergencyBook_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 200;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr64);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._EmergencyBook_Group4_c(),this._EmergencyBook_Group5_i(),this._EmergencyBook_MultistateButton1_i(),this._EmergencyBook_MultistateButton2_i(),this._EmergencyBook_MultistateButton3_i()];
            if(_loc3_)
            {
               §§goto(addr64);
            }
            addr64:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr69:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _EmergencyBook_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.bottom = 0;
               if(_loc2_)
               {
                  _loc1_.left = 10;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.mxmlContent = [this._EmergencyBook_StickyNoteComponent1_c()];
                     if(_loc3_)
                     {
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
            §§goto(addr73);
         }
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _EmergencyBook_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_)
         {
            _loc1_.width = 188;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.bottom = 26;
               if(_loc3_)
               {
                  _loc1_.height = 60;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.left = -4;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr77);
            }
            §§goto(addr72);
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._EmergencyBook_Array8_c);
         if(_loc3_)
         {
            addr72:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr77);
               }
            }
            §§goto(addr77);
         }
         addr77:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyBook_Array8_c() : Array
      {
         return [this._EmergencyBook_EmergencyProggresTimerComponent1_i()];
      }
      
      private function _EmergencyBook_EmergencyProggresTimerComponent1_i() : EmergencyProggresTimerComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:EmergencyProggresTimerComponent = new EmergencyProggresTimerComponent();
         if(!_loc2_)
         {
            _loc1_.width = 150;
            if(!_loc2_)
            {
               _loc1_.top = -12;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr52);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc2_)
         {
            _loc1_.revertProgress = true;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr89);
         }
         addr52:
         _loc1_.id = "emergencyTimer";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr79);
         }
         addr74:
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr79:
            this.emergencyTimer = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr89:
               BindingManager.executeBindings(this,"emergencyTimer",this.emergencyTimer);
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyBook_Group5_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr93);
            }
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = -74;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "sideContainer";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               addr88:
               this.sideContainer = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr93);
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr88);
         }
         addr93:
         BindingManager.executeBindings(this,"sideContainer",this.sideContainer);
         return _loc1_;
      }
      
      private function _EmergencyBook_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.imageNameLeft = "button_icon_arrow_right";
            if(!_loc3_)
            {
               _loc1_.libNameLeft = "gui_popups_emergencyBook";
               if(_loc2_)
               {
                  _loc1_.bottom = 0;
                  if(!_loc3_)
                  {
                     _loc1_.left = 8;
                     if(!_loc3_)
                     {
                        _loc1_.width = 185;
                        if(_loc2_)
                        {
                           _loc1_.includeInLayout = false;
                           if(!_loc3_)
                           {
                              _loc1_.visible = false;
                              if(_loc2_ || _loc3_)
                              {
                              }
                              addr105:
                              _loc1_.document = this;
                              if(_loc3_ && _loc3_)
                              {
                              }
                           }
                        }
                        addr115:
                        this.nextButton = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                     BindingManager.executeBindings(this,"nextButton",this.nextButton);
                  }
               }
               _loc1_.addEventListener("click",this.__nextButton_click);
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "nextButton";
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr115);
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr105);
            }
         }
         §§goto(addr115);
      }
      
      public function __nextButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.handleNextClick();
         }
      }
      
      private function _EmergencyBook_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || _loc2_)
         {
            _loc1_.bottom = 0;
            if(!_loc3_)
            {
               _loc1_.left = 8;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.width = 185;
                  if(_loc2_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.visible = false;
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.addEventListener("click",this.__selectButton_click);
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     §§goto(addr131);
                  }
                  _loc1_.id = "selectButton";
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr110:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr131);
               }
               addr115:
               this.selectButton = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr131);
            }
            BindingManager.executeBindings(this,"selectButton",this.selectButton);
            §§goto(addr131);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr110);
            }
            addr131:
            return _loc1_;
         }
         §§goto(addr115);
      }
      
      public function __selectButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleSelectClick();
         }
      }
      
      private function _EmergencyBook_MultistateButton3_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.bottom = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.left = 8;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.width = 185;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.styleName = "confirm";
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.includeInLayout = false;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr126:
                  BindingManager.executeBindings(this,"startButton",this.startButton);
                  §§goto(addr132);
               }
               addr87:
               _loc1_.libNameLeft = "gui_popups_paperPopup";
               if(_loc3_)
               {
                  _loc1_.addEventListener("click",this.__startButton_click);
                  if(_loc3_)
                  {
                     _loc1_.id = "startButton";
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(!_loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc3_)
                              {
                              }
                           }
                           addr132:
                           return _loc1_;
                        }
                     }
                  }
               }
               §§goto(addr126);
            }
            _loc1_.visible = false;
            if(_loc3_)
            {
               _loc1_.imageNameLeft = "button_icon_emergency";
               if(!_loc2_)
               {
                  §§goto(addr87);
               }
            }
         }
         this.startButton = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr126);
      }
      
      public function __startButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleStartClick();
         }
      }
      
      private function _EmergencyBook_Group6_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.left = -23;
            if(_loc3_)
            {
               _loc1_.top = -10;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._EmergencyBook_BriskImageDynaLib2_i(),this._EmergencyBook_BriskImageDynaLib3_i(),this._EmergencyBook_BriskImageDynaLib4_c()];
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.id = "imageGroup";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                              _loc1_.document = this;
                              if(_loc3_ || _loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  this.imageGroup = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"imageGroup",this.imageGroup);
         }
         return _loc1_;
      }
      
      private function _EmergencyBook_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.scaleX = 1;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.scaleY = 1;
               if(_loc2_)
               {
               }
            }
            _loc1_.top = 26;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.left = 10;
               if(!_loc2_)
               {
                  _loc1_.id = "emergencyImageTop";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr105);
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr99);
         }
         this.emergencyImageTop = _loc1_;
         if(_loc3_)
         {
            addr99:
            BindingManager.executeBindings(this,"emergencyImageTop",this.emergencyImageTop);
            §§goto(addr105);
         }
         addr105:
         return _loc1_;
      }
      
      private function _EmergencyBook_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "buildingImage";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                     addr78:
                     this.buildingImage = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr78);
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"buildingImage",this.buildingImage);
         addr89:
         return _loc1_;
      }
      
      private function _EmergencyBook_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.left = 8;
         if(_loc3_ || _loc3_)
         {
            _loc1_.top = 26;
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "paperclip_quest";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr74);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr74);
            }
         }
         addr74:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyBook_Group7_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.right = -5;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            addr87:
            _loc1_.document = this;
            §§goto(addr90);
         }
         _loc1_.top = 16;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 83;
            if(_loc2_)
            {
               _loc1_.width = 638;
               if(_loc3_)
               {
               }
               §§goto(addr90);
            }
            _loc1_.mxmlContent = [this._EmergencyBook_BriskImageDynaLib5_c(),this._EmergencyBook_HGroup3_c()];
            if(_loc3_ && _loc2_)
            {
            }
            addr90:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr87);
            }
         }
         §§goto(addr87);
      }
      
      private function _EmergencyBook_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "bubble_left";
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _EmergencyBook_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
               addr90:
               _loc1_.document = this;
            }
            §§goto(addr93);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr93);
         }
         _loc1_.mxmlContent = [this._EmergencyBook_LocaLabel1_i()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            addr93:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      private function _EmergencyBook_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.maxHeight = 83;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 85;
               if(_loc2_)
               {
               }
               §§goto(addr57);
            }
         }
         _loc1_.styleName = "flavorText";
         if(_loc3_)
         {
            _loc1_.typeWriterEffect = false;
            if(_loc3_)
            {
               addr57:
               _loc1_.id = "bubbleText";
               if(!_loc2_)
               {
                  addr69:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     addr84:
                     BindingManager.executeBindings(this,"bubbleText",this.bubbleText);
                  }
                  this.bubbleText = _loc1_;
                  if(_loc3_)
                  {
                     §§goto(addr84);
                  }
               }
               return _loc1_;
            }
            §§goto(addr69);
         }
         §§goto(addr84);
      }
      
      public function ___EmergencyBook_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bubbleText() : LocaLabel
      {
         return this._163334105bubbleText;
      }
      
      public function set bubbleText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._163334105bubbleText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._163334105bubbleText = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubbleText",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get buildingImage() : BriskImageDynaLib
      {
         return this._400476409buildingImage;
      }
      
      public function set buildingImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._400476409buildingImage;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._400476409buildingImage = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildingImage",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentLeft() : HGroup
      {
         return this._389389280contentLeft;
      }
      
      public function set contentLeft(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._389389280contentLeft;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._389389280contentLeft = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentLeft",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get emergencyImageTop() : BriskImageDynaLib
      {
         return this._1038378667emergencyImageTop;
      }
      
      public function set emergencyImageTop(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1038378667emergencyImageTop;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1038378667emergencyImageTop = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr69:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emergencyImageTop",_loc2_,param1));
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr69);
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get emergencyTimer() : EmergencyProggresTimerComponent
      {
         return this._1260772300emergencyTimer;
      }
      
      public function set emergencyTimer(param1:EmergencyProggresTimerComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1260772300emergencyTimer;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1260772300emergencyTimer = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emergencyTimer",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get imageGroup() : Group
      {
         return this._1464992284imageGroup;
      }
      
      public function set imageGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1464992284imageGroup;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"imageGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1464992284imageGroup = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr54);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get nextButton() : MultistateButton
      {
         return this._1749722107nextButton;
      }
      
      public function set nextButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1749722107nextButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1749722107nextButton = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nextButton",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get selectButton() : MultistateButton
      {
         return this._1555143502selectButton;
      }
      
      public function set selectButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1555143502selectButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1555143502selectButton = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"selectButton",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get sideContainer() : Group
      {
         return this._905683178sideContainer;
      }
      
      public function set sideContainer(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._905683178sideContainer;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sideContainer",_loc2_,param1));
            }
            §§goto(addr78);
         }
         this._905683178sideContainer = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§goto(addr70);
               }
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get startButton() : MultistateButton
      {
         return this._1943111220startButton;
      }
      
      public function set startButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1943111220startButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"startButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1943111220startButton = param1;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr54);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get successBarComponent() : EmergencySuccessBarComponent
      {
         return this._159927757successBarComponent;
      }
      
      public function set successBarComponent(param1:EmergencySuccessBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._159927757successBarComponent;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._159927757successBarComponent = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"successBarComponent",_loc2_,param1));
         addr77:
      }
   }
}

