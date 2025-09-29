package net.bigpoint.cityrama.view.schoolBook.ui.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.HeaderComponentSmall;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.cityrama.view.schoolBook.ui.events.SchoolBookEvent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class SchoolBookEducationContentRight extends Group
   {
      private var _1322365109boostButton:MultistateButton;
      
      private var _1578852477buySkillsPointsButton:MultistateButton;
      
      private var _398367733checkMark:BriskImageDynaLib;
      
      private var _443494924dextroButton:DynamicPlusButton;
      
      private var _1632808699dextroPriceLabel:LocaLabel;
      
      private var _1414006863educationContent:HGroup;
      
      private var _858045819educationDurationContainer:HGroup;
      
      private var _734861048educationDurationLabel:LocaLabel;
      
      private var _1207421672educationPointsHeader:HeaderComponentSmall;
      
      private var _1792817277educationTimer:TimerBarComponent;
      
      private var _1575867244epGroup:HGroup;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _1264025245noMoreStepsLabel:LocaLabel;
      
      private var _1481293013priceLabel:LocaLabel;
      
      private var _1939953833pricesContainer:VGroup;
      
      private var _1873300278pricesLabel:LocaLabel;
      
      private var _423293566skillPointContainer:HGroup;
      
      private var _2079322838skillPointRangeLabel:LocaLabel;
      
      private var _1943111220startButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _skillPointPrice:int;
      
      private var _educationRunning:Boolean;
      
      private var _instantFinishData:Object;
      
      private var _instantFinishDataDirty:Boolean = false;
      
      public function SchoolBookEducationContentRight()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr57);
         }
         mx_internal::_document = this;
         if(!_loc1_)
         {
            this.mxmlContent = [this._SchoolBookEducationContentRight_Group2_c(),this._SchoolBookEducationContentRight_HGroup6_c()];
            if(_loc2_)
            {
               §§goto(addr57);
            }
         }
         addr57:
         this.addEventListener("creationComplete",this.___SchoolBookEducationContentRight_Group1_creationComplete);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr46);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && Boolean(param1)))
            {
               return;
            }
         }
         else
         {
            §§goto(addr46);
         }
         addr46:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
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
            this.educationPointsHeader.label = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.getEducationPoints");
            if(_loc1_)
            {
            }
            addr44:
            this.startButton.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.getSkillPoints");
            if(!(_loc1_ && _loc2_))
            {
               addr59:
               this.dextroButton.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.getSkillPointsDextro");
               if(_loc1_)
               {
               }
               §§goto(addr89);
            }
            this.pricesContainer.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.getPointsFromTraining");
            if(!(_loc1_ && Boolean(this)))
            {
               addr89:
               this.buySkillsPointsButton.label = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.buy");
               if(!(_loc1_ && Boolean(this)))
               {
                  addr103:
                  this.pricesLabel.text = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.prices");
               }
               return;
            }
            §§goto(addr103);
            addr38:
            addr40:
         }
         §§push(this.startButton);
         if(!_loc1_)
         {
            §§push(LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.start"));
            if(!_loc1_)
            {
               §§pop().label = §§pop();
               if(_loc2_)
               {
                  §§goto(addr38);
               }
               §§goto(addr59);
            }
            §§goto(addr44);
         }
         §§goto(addr40);
      }
      
      private function handleStartClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            dispatchEvent(new SchoolBookEvent(SchoolBookEvent.SCHOOL_START_EDUCATION,true,true));
         }
      }
      
      public function set educationRunning(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._educationRunning = param1;
            if(!(_loc2_ && param1))
            {
               if(param1)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr66);
            }
         }
         this.noMoreStepsAvailable = param1;
         if(!(_loc2_ && Boolean(this)))
         {
            this.noMoreStepsLabel.text = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.educationrunning");
         }
         addr66:
      }
      
      public function set noMoreStepsAvailable(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1)
            {
               if(!_loc2_)
               {
                  §§push(this.noMoreStepsLabel);
                  if(_loc3_)
                  {
                     §§push(true);
                     if(_loc3_ || _loc3_)
                     {
                        §§pop().visible = §§pop();
                        if(!_loc2_)
                        {
                           this.educationContent.visible = false;
                           if(_loc3_ || param1)
                           {
                           }
                        }
                        §§push(this.noMoreStepsLabel);
                        if(_loc3_)
                        {
                           §§pop().text = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.stepsMax");
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                        §§goto(addr87);
                     }
                     addr80:
                     §§pop().visible = §§pop();
                     if(_loc3_)
                     {
                     }
                     §§goto(addr87);
                  }
               }
               this.educationContent.visible = true;
               §§goto(addr87);
            }
            else
            {
               §§push(this.noMoreStepsLabel);
            }
            §§goto(addr80);
            §§push(false);
         }
         addr87:
      }
      
      public function setNextSkillPoints(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.skillPointContainer.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.nextLevelGives",[param1.toString(),param1.toString()]);
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         this.skillPointRangeLabel.text = param1.toString();
         addr41:
      }
      
      public function set educationPrice(param1:int) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            this.priceLabel.text = LocaUtils.getThousendSeperatedNumber(param1);
            if(!(_loc4_ && _loc2_))
            {
               this._skillPointPrice = param1;
               if(_loc3_)
               {
               }
            }
            this.buySkillsPointsButton.visible = param1 > 0;
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         this.epGroup.visible = this.epGroup.includeInLayout = param1 > 0;
         addr68:
      }
      
      public function set educationPriceDextro(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.dextroPriceLabel.text = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.dextroPrice",[param1.toString()]);
            if(!_loc3_)
            {
               this.dextroButton.enabled = param1 > 0;
            }
         }
      }
      
      public function set hasEnoughPoints(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.checkMark);
            if(_loc2_ || _loc3_)
            {
               addr50:
               if(!param1)
               {
                  §§push("checkmark_gray");
               }
               §§pop().dynaBmpSourceName = §§pop();
               if(!(_loc3_ && Boolean(this)))
               {
                  this.buySkillsPointsButton.enabled = param1;
               }
            }
            §§push("checkmark_green");
            if(_loc3_ && param1)
            {
            }
            §§goto(addr50);
         }
      }
      
      public function set hasEnoughDextro(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.dextroButton);
            §§push(param1);
            if(!_loc2_)
            {
               §§push(!§§pop());
            }
            §§pop().showPlus = §§pop();
         }
      }
      
      public function set stepDuration(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.educationDurationContainer.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.nextLevelLastsLonger",[param1.toString()]);
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr65);
         }
         §§push(this.educationDurationLabel);
         §§push("+ ");
         if(_loc3_ || Boolean(this))
         {
            §§push(§§pop() + param1);
         }
         §§pop().text = §§pop();
         addr65:
      }
      
      private function handlePointBuyClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            dispatchEvent(new SchoolBookEvent(SchoolBookEvent.SCHOOL_BUY_POINTS,true));
         }
      }
      
      private function handleDextroBuyClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(this.dextroButton.showPlus)
            {
               if(_loc3_)
               {
                  dispatchEvent(new SchoolBookEvent(SchoolBookEvent.SCHOOL_BUY_DEXTRO,true));
                  if(_loc2_)
                  {
                  }
               }
            }
            else
            {
               dispatchEvent(new SchoolBookEvent(SchoolBookEvent.SCHOOL_USE_DEXTRO,true));
            }
            §§goto(addr51);
         }
         addr51:
      }
      
      public function set harvestValues(param1:TimerBarComponentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            param1.userMayStart = true;
            if(!_loc2_)
            {
               §§push(this.educationTimer);
               if(_loc3_ || _loc3_)
               {
                  §§pop().data = param1;
                  if(_loc3_)
                  {
                     §§push(this.educationTimer);
                     if(!_loc2_)
                     {
                        §§pop().progressBar.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.trainingDuration");
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(this.educationTimer);
                        }
                     }
                  }
               }
               §§pop().boostButton.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.useExpresso");
               if(_loc2_)
               {
               }
            }
            this.startButton.enabled = param1.waitingForStart;
         }
      }
      
      private function boostButton_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            this.educationTimer.visible = this.educationTimer.includeInLayout = false;
            if(!(_loc3_ && _loc3_))
            {
               this.infoLabel.visible = this.infoLabel.includeInLayout = true;
            }
         }
      }
      
      private function boostButton_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            var _loc2_:Boolean;
            this.educationTimer.includeInLayout = _loc2_ = true;
            this.educationTimer.visible = _loc2_;
            if(!(_loc4_ && _loc2_))
            {
               this.infoLabel.visible = this.infoLabel.includeInLayout = false;
            }
         }
      }
      
      private function boostButton_clickHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:SchoolBookEvent = new SchoolBookEvent(SchoolBookEvent.SCHOOL_BOOST_EDUCATION,true);
         if(_loc3_)
         {
            _loc2_.educationRunning = this._educationRunning;
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr43);
         }
         dispatchEvent(_loc2_);
         addr43:
      }
      
      public function set instantFinishData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(!RandomUtilities.isEqual(this._instantFinishData,param1))
            {
               if(_loc3_)
               {
                  this._instantFinishData = param1;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr65);
         }
         this._instantFinishDataDirty = true;
         if(_loc3_ || _loc3_)
         {
            invalidateProperties();
         }
         addr65:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.commitProperties();
            if(_loc1_)
            {
               if(this._instantFinishDataDirty)
               {
                  if(!_loc2_)
                  {
                     this._instantFinishDataDirty = false;
                     if(!_loc2_)
                     {
                        this.infoLabel.text = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.boostLabel",[this._instantFinishData.cost]);
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr77:
                  this.boostButton.priceToConfirm = this._instantFinishData.cost;
                  addr75:
               }
               §§goto(addr81);
            }
         }
         §§push(this.boostButton);
         if(!_loc2_)
         {
            §§pop().showPlus = this._instantFinishData.cost > this._instantFinishData.rcStock;
            if(!_loc2_)
            {
               §§goto(addr75);
            }
            addr81:
            return;
         }
         §§goto(addr77);
      }
      
      private function _SchoolBookEducationContentRight_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.verticalCenter = -15;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr68);
            }
         }
         _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_BriskImageDynaLib1_c(),this._SchoolBookEducationContentRight_VGroup1_c()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr68);
               }
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_schoolBook";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "bluepostit_largerect";
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr66);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  addr67:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_Group3_c(),this._SchoolBookEducationContentRight_Group4_c()];
               if(_loc2_)
               {
                  §§goto(addr67);
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_HeaderComponentSmall1_i()];
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr51);
            }
            §§goto(addr48);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr48:
               _loc1_.document = this;
               §§goto(addr51);
            }
         }
         addr51:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_HeaderComponentSmall1_i() : HeaderComponentSmall
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HeaderComponentSmall = new HeaderComponentSmall();
         if(!_loc2_)
         {
            _loc1_.left = 20;
            if(!_loc2_)
            {
               _loc1_.right = 25;
               if(_loc3_)
               {
                  _loc1_.textHAlign = "center";
                  if(_loc3_)
                  {
                     _loc1_.id = "educationPointsHeader";
                     if(_loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr74:
                  this.educationPointsHeader = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr74);
            }
         }
         BindingManager.executeBindings(this,"educationPointsHeader",this.educationPointsHeader);
         addr85:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_BriskImageDynaLib2_c(),this._SchoolBookEducationContentRight_LocaLabel1_i(),this._SchoolBookEducationContentRight_HGroup1_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_schoolBook";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "postit_schoolLayer";
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  addr64:
                  _loc1_.document = this;
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.width = 340;
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = 30;
               if(!_loc3_)
               {
                  _loc1_.left = 35;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.styleName = "schoolBookText";
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.id = "noMoreStepsLabel";
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr104);
               }
               §§goto(addr88);
            }
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            addr88:
            this.noMoreStepsLabel = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               BindingManager.executeBindings(this,"noMoreStepsLabel",this.noMoreStepsLabel);
            }
            §§goto(addr104);
         }
         addr104:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.paddingRight = 15;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr72);
            }
            _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_Group5_c(),this._SchoolBookEducationContentRight_BriskImageDynaLib5_c(),this._SchoolBookEducationContentRight_Group7_c()];
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr72);
            }
            addr72:
            _loc1_.id = "educationContent";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr109);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr109:
            this.educationContent = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               BindingManager.executeBindings(this,"educationContent",this.educationContent);
            }
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _SchoolBookEducationContentRight_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_VGroup2_c()];
               if(_loc2_ || Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         _loc1_.document = this;
         addr51:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_HGroup2_i(),this._SchoolBookEducationContentRight_HGroup3_i()];
                  if(!(_loc2_ && _loc2_))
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
      
      private function _SchoolBookEducationContentRight_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_Group6_c(),this._SchoolBookEducationContentRight_LocaLabel2_i()];
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "skillPointContainer";
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               addr77:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr82:
                  this.skillPointContainer = _loc1_;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr98);
               }
            }
            §§goto(addr92);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr77);
            }
            addr92:
            BindingManager.executeBindings(this,"skillPointContainer",this.skillPointContainer);
            addr98:
            return _loc1_;
         }
         §§goto(addr82);
      }
      
      private function _SchoolBookEducationContentRight_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 25;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.height = 25;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_BriskImageDynaLib3_c()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "icon_skillpoint";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "schoolBookText";
            if(!_loc2_)
            {
               _loc1_.id = "skillPointRangeLabel";
               if(_loc2_ && Boolean(this))
               {
               }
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
               §§goto(addr74);
            }
         }
         this.skillPointRangeLabel = _loc1_;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"skillPointRangeLabel",this.skillPointRangeLabel);
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_BriskImageDynaLib4_c(),this._SchoolBookEducationContentRight_LocaLabel3_i()];
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "educationDurationContainer";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr67:
                     this.educationDurationContainer = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr77:
                  BindingManager.executeBindings(this,"educationDurationContainer",this.educationDurationContainer);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr67);
         }
         §§goto(addr77);
      }
      
      private function _SchoolBookEducationContentRight_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc2_ || Boolean(this))
            {
            }
            addr68:
            _loc1_.document = this;
            §§goto(addr71);
         }
         _loc1_.dynaBmpSourceName = "timer_clock";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            addr71:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _SchoolBookEducationContentRight_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "schoolBookText";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "educationDurationLabel";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr74:
                  this.educationDurationLabel = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               addr79:
               BindingManager.executeBindings(this,"educationDurationLabel",this.educationDurationLabel);
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr74);
         }
         §§goto(addr79);
      }
      
      private function _SchoolBookEducationContentRight_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.height = 80;
               if(!_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "good_divider";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr62);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_Group7_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_VGroup3_c()];
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_VGroup4_i(),this._SchoolBookEducationContentRight_HGroup5_c()];
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_VGroup4_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_LocaLabel4_i(),this._SchoolBookEducationContentRight_HGroup4_i()];
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr88);
         }
         _loc1_.id = "pricesContainer";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr73);
               }
               addr73:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr78:
                  this.pricesContainer = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                     addr88:
                     BindingManager.executeBindings(this,"pricesContainer",this.pricesContainer);
                  }
               }
               return _loc1_;
            }
            §§goto(addr78);
         }
         §§goto(addr88);
      }
      
      private function _SchoolBookEducationContentRight_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "schoolBookText";
            if(!_loc2_)
            {
               _loc1_.id = "pricesLabel";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr64);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            addr64:
            this.pricesLabel = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               addr74:
               BindingManager.executeBindings(this,"pricesLabel",this.pricesLabel);
            }
            addr80:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _SchoolBookEducationContentRight_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_BriskImageDynaLib6_c(),this._SchoolBookEducationContentRight_LocaLabel5_i(),this._SchoolBookEducationContentRight_BriskImageDynaLib7_i()];
                     if(_loc2_)
                     {
                     }
                     §§goto(addr110);
                  }
                  addr72:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr94);
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(this))
            {
               addr94:
               this.epGroup = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
                  BindingManager.executeBindings(this,"epGroup",this.epGroup);
               }
            }
            §§goto(addr110);
         }
         _loc1_.id = "epGroup";
         if(_loc2_ || _loc2_)
         {
            §§goto(addr72);
         }
         addr110:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "ep_icon";
               if(_loc2_ && _loc3_)
               {
               }
               addr69:
               _loc1_.document = this;
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr69);
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "schoolBookText";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "priceLabel";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr73:
                  BindingManager.executeBindings(this,"priceLabel",this.priceLabel);
               }
            }
            this.priceLabel = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr73);
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_green";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.width = 31;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.height = 26;
                     if(_loc3_)
                     {
                     }
                  }
                  addr104:
                  BindingManager.executeBindings(this,"checkMark",this.checkMark);
               }
               addr67:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               this.checkMark = _loc1_;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr104);
               }
            }
            return _loc1_;
         }
         _loc1_.id = "checkMark";
         if(_loc3_)
         {
            §§goto(addr67);
         }
         §§goto(addr104);
      }
      
      private function _SchoolBookEducationContentRight_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_Group8_c(),this._SchoolBookEducationContentRight_DynamicPlusButton1_i()];
               if(_loc2_)
               {
               }
               §§goto(addr73);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr73);
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_LocaLabel6_i(),this._SchoolBookEducationContentRight_MultistateButton1_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr63);
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_LocaLabel6_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.styleName = "residentialProgressComment";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "dextroPriceLabel";
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr99:
               BindingManager.executeBindings(this,"dextroPriceLabel",this.dextroPriceLabel);
            }
            this.dextroPriceLabel = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr99);
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.addEventListener("click",this.__buySkillsPointsButton_click);
               if(_loc2_)
               {
                  _loc1_.id = "buySkillsPointsButton";
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr85:
                  BindingManager.executeBindings(this,"buySkillsPointsButton",this.buySkillsPointsButton);
               }
               addr58:
               _loc1_.document = this;
               if(!(_loc3_ && _loc3_))
               {
                  addr75:
                  this.buySkillsPointsButton = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr85);
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr58);
            }
            §§goto(addr85);
         }
         §§goto(addr75);
      }
      
      public function __buySkillsPointsButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handlePointBuyClick(param1);
         }
      }
      
      private function _SchoolBookEducationContentRight_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(!_loc3_)
         {
            _loc1_.width = 40;
            if(!_loc3_)
            {
               _loc1_.iconImageName = "btn_icon_dextro";
               if(_loc3_ && Boolean(this))
               {
               }
               addr44:
               _loc1_.showSparkle = true;
               if(!_loc3_)
               {
                  _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.addEventListener("click",this.__dextroButton_click);
                     if(_loc3_)
                     {
                     }
                  }
                  addr81:
                  _loc1_.addEventListener("mouseOut",this.__dextroButton_mouseOut);
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.id = "dextroButton";
                     if(_loc2_ || _loc2_)
                     {
                        addr103:
                        if(!_loc1_.document)
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        this.dextroButton = _loc1_;
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                     addr135:
                     BindingManager.executeBindings(this,"dextroButton",this.dextroButton);
                  }
               }
               _loc1_.addEventListener("mouseOver",this.__dextroButton_mouseOver);
               if(!_loc3_)
               {
                  §§goto(addr81);
               }
               §§goto(addr103);
            }
            return _loc1_;
         }
         _loc1_.iconLibName = "gui_popups_schoolBook";
         if(_loc2_ || _loc2_)
         {
            §§goto(addr44);
         }
         §§goto(addr135);
      }
      
      public function __dextroButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleDextroBuyClick(param1);
         }
      }
      
      public function __dextroButton_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.buySkillsPointsButton.visible = false;
         }
      }
      
      public function __dextroButton_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(this.buySkillsPointsButton);
            §§push(this._skillPointPrice == 0);
            if(!(_loc2_ && _loc2_))
            {
               §§push(!§§pop());
            }
            §§pop().visible = §§pop();
         }
      }
      
      private function _SchoolBookEducationContentRight_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.paddingLeft = 10;
               if(!_loc2_)
               {
                  _loc1_.bottom = 5;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr93:
                  _loc1_.document = this;
                  §§goto(addr96);
               }
            }
            _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_HGroup7_c(),this._SchoolBookEducationContentRight_MultistateButton3_i()];
            addr62:
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr96:
               return _loc1_;
            }
            §§goto(addr93);
         }
         _loc1_.paddingRight = 10;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr62);
         }
         §§goto(addr93);
      }
      
      private function _SchoolBookEducationContentRight_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 4;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._SchoolBookEducationContentRight_TimerBarComponent1_i(),this._SchoolBookEducationContentRight_LocaLabel7_i(),this._SchoolBookEducationContentRight_MultistateButton2_i()];
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr82);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!_loc2_)
         {
            _loc1_.showBoostButton = false;
            if(!_loc2_)
            {
               _loc1_.maxWidth = 137;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.minWidth = 137;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.id = "educationTimer";
                     if(_loc2_)
                     {
                     }
                     addr94:
                     BindingManager.executeBindings(this,"educationTimer",this.educationTimer);
                  }
                  §§goto(addr100);
               }
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr94);
            }
         }
         addr84:
         this.educationTimer = _loc1_;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr94);
         }
         addr100:
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_LocaLabel7_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.maxWidth = 137;
               if(_loc2_ || _loc2_)
               {
               }
               addr59:
               _loc1_.styleName = "residentialProgressComment";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.visible = false;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.includeInLayout = false;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.text = "DEV: buy this for 123MM";
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                     _loc1_.id = "infoLabel";
                     if(_loc2_ || Boolean(this))
                     {
                        addr116:
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr143:
                  this.infoLabel = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr153:
                     BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr143);
               }
               §§goto(addr153);
            }
            _loc1_.minWidth = 137;
            if(_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr59);
               }
               §§goto(addr116);
            }
            §§goto(addr143);
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationContentRight_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.width = 40;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.imageNameLeft = "dd_button_icon";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.libNameLeft = "gui_resources_icons";
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr81);
               }
               _loc1_.addEventListener("rollOver",this.__boostButton_rollOver);
               addr55:
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.addEventListener("rollOut",this.__boostButton_rollOut);
                  if(_loc3_)
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr88);
               }
            }
            this.boostButton = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               addr81:
               _loc1_.addEventListener("click",this.__boostButton_click);
               if(_loc3_)
               {
                  addr88:
                  _loc1_.id = "boostButton";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr131);
                     }
                  }
               }
               BindingManager.executeBindings(this,"boostButton",this.boostButton);
               §§goto(addr131);
            }
            addr131:
            return _loc1_;
         }
         _loc1_.useConfirmation = true;
         if(_loc3_)
         {
            §§goto(addr55);
         }
         §§goto(addr81);
      }
      
      public function __boostButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.boostButton_rollOverHandler(param1);
         }
      }
      
      public function __boostButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.boostButton_rollOutHandler(param1);
         }
      }
      
      public function __boostButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.boostButton_clickHandler(param1);
         }
      }
      
      private function _SchoolBookEducationContentRight_MultistateButton3_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.imageNameLeft = "button_icon_education";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         _loc1_.addEventListener("click",this.__startButton_click);
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.id = "startButton";
            if(_loc2_)
            {
               addr78:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr111);
                  }
                  §§goto(addr105);
               }
               this.startButton = _loc1_;
               if(!_loc3_)
               {
                  addr105:
                  BindingManager.executeBindings(this,"startButton",this.startButton);
               }
               §§goto(addr111);
            }
            addr111:
            return _loc1_;
         }
         §§goto(addr105);
      }
      
      public function __startButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.handleStartClick(param1);
         }
      }
      
      public function ___SchoolBookEducationContentRight_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get boostButton() : MultistateButton
      {
         return this._1322365109boostButton;
      }
      
      public function set boostButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1322365109boostButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1322365109boostButton = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boostButton",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buySkillsPointsButton() : MultistateButton
      {
         return this._1578852477buySkillsPointsButton;
      }
      
      public function set buySkillsPointsButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1578852477buySkillsPointsButton;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1578852477buySkillsPointsButton = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buySkillsPointsButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get checkMark() : BriskImageDynaLib
      {
         return this._398367733checkMark;
      }
      
      public function set checkMark(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._398367733checkMark;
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
         this._398367733checkMark = param1;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkMark",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get dextroButton() : DynamicPlusButton
      {
         return this._443494924dextroButton;
      }
      
      public function set dextroButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._443494924dextroButton;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._443494924dextroButton = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dextroButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get dextroPriceLabel() : LocaLabel
      {
         return this._1632808699dextroPriceLabel;
      }
      
      public function set dextroPriceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1632808699dextroPriceLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1632808699dextroPriceLabel = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dextroPriceLabel",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get educationContent() : HGroup
      {
         return this._1414006863educationContent;
      }
      
      public function set educationContent(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1414006863educationContent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1414006863educationContent = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"educationContent",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get educationDurationContainer() : HGroup
      {
         return this._858045819educationDurationContainer;
      }
      
      public function set educationDurationContainer(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._858045819educationDurationContainer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._858045819educationDurationContainer = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"educationDurationContainer",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get educationDurationLabel() : LocaLabel
      {
         return this._734861048educationDurationLabel;
      }
      
      public function set educationDurationLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._734861048educationDurationLabel;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._734861048educationDurationLabel = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"educationDurationLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get educationPointsHeader() : HeaderComponentSmall
      {
         return this._1207421672educationPointsHeader;
      }
      
      public function set educationPointsHeader(param1:HeaderComponentSmall) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1207421672educationPointsHeader;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1207421672educationPointsHeader = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"educationPointsHeader",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get educationTimer() : TimerBarComponent
      {
         return this._1792817277educationTimer;
      }
      
      public function set educationTimer(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1792817277educationTimer;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1792817277educationTimer = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"educationTimer",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get epGroup() : HGroup
      {
         return this._1575867244epGroup;
      }
      
      public function set epGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1575867244epGroup;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this._1575867244epGroup = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"epGroup",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1213523686infoLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1213523686infoLabel = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get noMoreStepsLabel() : LocaLabel
      {
         return this._1264025245noMoreStepsLabel;
      }
      
      public function set noMoreStepsLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1264025245noMoreStepsLabel;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1264025245noMoreStepsLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"noMoreStepsLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get priceLabel() : LocaLabel
      {
         return this._1481293013priceLabel;
      }
      
      public function set priceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1481293013priceLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLabel",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1481293013priceLabel = param1;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get pricesContainer() : VGroup
      {
         return this._1939953833pricesContainer;
      }
      
      public function set pricesContainer(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1939953833pricesContainer;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1939953833pricesContainer = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricesContainer",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get pricesLabel() : LocaLabel
      {
         return this._1873300278pricesLabel;
      }
      
      public function set pricesLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1873300278pricesLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1873300278pricesLabel = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricesLabel",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get skillPointContainer() : HGroup
      {
         return this._423293566skillPointContainer;
      }
      
      public function set skillPointContainer(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._423293566skillPointContainer;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._423293566skillPointContainer = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"skillPointContainer",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get skillPointRangeLabel() : LocaLabel
      {
         return this._2079322838skillPointRangeLabel;
      }
      
      public function set skillPointRangeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2079322838skillPointRangeLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._2079322838skillPointRangeLabel = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"skillPointRangeLabel",_loc2_,param1));
            }
         }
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"startButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1943111220startButton = param1;
         if(_loc4_)
         {
            §§goto(addr54);
         }
         §§goto(addr65);
      }
   }
}

