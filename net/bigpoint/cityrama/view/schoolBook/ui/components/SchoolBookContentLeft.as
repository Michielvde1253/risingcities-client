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
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.ServerProfessionalConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.model.schoolBook.vo.EducationAttributeVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeThresholdDTO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.HeaderComponentSmall;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StatsProgressbar;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.ScrollTextItemRenderer;
   import net.bigpoint.cityrama.view.departmentBook.ui.skins.VScrollItemSkin;
   import net.bigpoint.cityrama.view.schoolBook.CharacteristicsEntryVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class SchoolBookContentLeft extends Group
   {
      private var _3016318bar1:StatsProgressbar;
      
      private var _3016319bar2:StatsProgressbar;
      
      private var _3016320bar3:StatsProgressbar;
      
      private var _1790172313characterList:List;
      
      private var _1846981337informationHeader:HeaderComponentSmall;
      
      private var _899351961operationsHeader:HeaderComponentSmall;
      
      private var _1769452383operationsLeftLabel:LocaLabel;
      
      private var _1795780411professionalSlot:SpecialistSlotComponent;
      
      private var _227692281skillPointsLeftLabel:LocaLabel;
      
      private var _951519628statPointsBadge:BriskImageDynaLib;
      
      private var _151014688statsGroup:VGroup;
      
      private var _155112853statsLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _unassignedSkillPoints:int;
      
      public function SchoolBookContentLeft()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr67);
         }
         mx_internal::_document = this;
         if(_loc2_)
         {
            this.mxmlContent = [this._SchoolBookContentLeft_BriskImageDynaLib1_c(),this._SchoolBookContentLeft_VGroup1_c()];
            if(_loc1_ && _loc1_)
            {
            }
            §§goto(addr67);
         }
         this.addEventListener("creationComplete",this.___SchoolBookContentLeft_Group1_creationComplete);
         addr67:
      }
      
      private static function getTraitThresHolds(param1:EducationAttributeVo) : Vector.<StatsProgressBarTraitThresholdsVo>
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc4_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc5_:StatsProgressBarTraitThresholdsVo = null;
         var _loc2_:Vector.<StatsProgressBarTraitThresholdsVo> = new Vector.<StatsProgressBarTraitThresholdsVo>(0);
         §§push(param1.maxCap);
         if(_loc8_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         for each(_loc4_ in param1.attributeThresholds)
         {
            _loc5_ = new StatsProgressBarTraitThresholdsVo();
            if(_loc8_)
            {
               if(_loc4_.type == ServerProfessionalConstants.TRAIT_UNLOCK)
               {
                  if(_loc8_)
                  {
                  }
                  addr99:
                  _loc5_.thresholdScalar = _loc4_.threshold / _loc3_;
                  if(_loc8_)
                  {
                     addr107:
                     _loc2_.push(_loc5_);
                  }
               }
               continue;
            }
            if(_loc4_.threshold <= param1.attributePoints + param1.tempMod)
            {
               continue;
            }
            if(!(_loc9_ && SchoolBookContentLeft))
            {
               _loc5_.tier = _loc4_.value;
               if(_loc9_ && SchoolBookContentLeft)
               {
                  continue;
               }
               §§goto(addr99);
            }
            §§goto(addr107);
         }
         return _loc2_;
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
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
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            this.informationHeader.label = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.information");
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr57);
         }
         this.operationsHeader.label = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.operations");
         if(!_loc2_)
         {
            §§goto(addr57);
         }
         addr57:
         this.statsLabel.text = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.stats");
      }
      
      public function set studentData(param1:ProfessionalSlotVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.professionalSlot.data = param1;
            if(!(_loc2_ && _loc2_))
            {
               this.operationsLeftLabel.text = param1.operationsLeft.toString();
               if(!_loc2_)
               {
                  this.characteristics = param1.traits;
               }
            }
         }
      }
      
      private function set characteristics(param1:Vector.<CharacteristicsEntryVo>) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:int = 0;
         var _loc2_:ArrayCollection = new ArrayCollection();
         if(!_loc5_)
         {
            if(param1.length)
            {
               if(_loc4_)
               {
               }
               addr42:
               do
               {
                  if(_loc3_ >= param1.length)
                  {
                     if(!_loc5_)
                     {
                        break;
                     }
                     §§goto(addr64);
                  }
                  _loc2_.addItem(param1[_loc3_]);
                  if(!_loc4_)
                  {
                     break;
                  }
                  _loc3_++;
               }
               while(_loc4_);
               
            }
            this.characterList.dataProvider = _loc2_;
            addr64:
            return;
         }
         _loc3_ = 0;
         §§goto(addr42);
      }
      
      public function set skillPointsAvailable(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.skillPointsLeftLabel.text = param1.toString();
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr63);
         }
         this.bar1.enablePlusClick = param1 > 0;
         if(_loc3_)
         {
            this.bar3.enablePlusClick = param1 > 0;
            if(!_loc2_)
            {
               §§goto(addr63);
            }
            addr63:
            this.bar2.enablePlusClick = param1 > 0;
            if(_loc3_ || _loc3_)
            {
               addr76:
               this._unassignedSkillPoints = param1;
            }
            return;
         }
         §§goto(addr76);
      }
      
      public function get skillPointsAvailable() : int
      {
         return this._unassignedSkillPoints;
      }
      
      public function set attributes(param1:Vector.<EducationAttributeVo>) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:EducationAttributeVo = null;
         var _loc2_:Vector.<StatsProgressbar> = new <StatsProgressbar>[this.bar1,this.bar2,this.bar3];
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:* = param1;
         while(true)
         {
            for each(_loc4_ in _loc6_)
            {
               if(!_loc7_)
               {
                  _loc2_[_loc3_].styleName = _loc4_.attributeType;
                  if(!_loc7_)
                  {
                     _loc2_[_loc3_].type = _loc4_.attributeType;
                     if(_loc8_ || Boolean(this))
                     {
                        _loc2_[_loc3_].progress = (_loc4_.attributePoints + _loc4_.tempMod) / _loc4_.maxCap;
                        if(_loc8_)
                        {
                           _loc2_[_loc3_].traitThresholds = getTraitThresHolds(_loc4_);
                           if(_loc7_ && Boolean(param1))
                           {
                           }
                           break;
                        }
                     }
                     addr140:
                     _loc3_++;
                     if(!(_loc8_ || Boolean(_loc3_)))
                     {
                        continue;
                     }
                  }
                  addr155:
                  if(_loc3_ > _loc2_.length)
                  {
                     if(_loc8_)
                     {
                        break;
                     }
                  }
                  continue;
               }
               _loc2_[_loc3_].enablePlusClick = this.unassignedSkillPoints && (_loc4_.attributePoints + _loc4_.tempMod) / _loc4_.maxCap != 1;
               if(_loc8_ || Boolean(_loc3_))
               {
                  §§goto(addr140);
               }
               §§goto(addr155);
            }
            return;
         }
         throw new RamaCityError(this + " UI supports max 3 Attributes ATM");
      }
      
      public function set educationFinished(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.bar1);
            §§push(param1);
            if(!(_loc3_ && _loc3_))
            {
               §§push(!§§pop());
            }
            §§pop().enablePlusClick = §§pop();
            if(_loc2_)
            {
               §§push(this.bar3);
               §§push(param1);
               if(_loc2_)
               {
                  §§push(!§§pop());
               }
               §§pop().enablePlusClick = §§pop();
               if(_loc2_ || _loc2_)
               {
                  §§push(this.bar2);
                  §§push(param1);
                  if(_loc2_)
                  {
                     §§push(!§§pop());
                  }
                  §§pop().enablePlusClick = §§pop();
                  if(_loc2_ || param1)
                  {
                  }
                  §§goto(addr99);
               }
            }
            §§push(this.skillPointsLeftLabel);
            §§push(param1);
            if(_loc2_ || Boolean(this))
            {
               §§push(!§§pop());
            }
            §§pop().visible = §§pop();
            if(_loc2_)
            {
            }
            §§goto(addr99);
         }
         §§push(this.statPointsBadge);
         §§push(param1);
         if(_loc2_)
         {
            §§push(!§§pop());
         }
         §§pop().visible = §§pop();
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr99);
         }
         addr99:
         this.checkActiveEmergencyFeature();
      }
      
      private function checkActiveEmergencyFeature() : void
      {
      }
      
      public function get unassignedSkillPoints() : Boolean
      {
         return this._unassignedSkillPoints > 0;
      }
      
      private function _SchoolBookContentLeft_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quadrillepaper_breit";
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_schoolBook";
               if(_loc3_)
               {
               }
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr89:
            _loc1_.document = this;
            §§goto(addr92);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.paddingTop = 20;
            if(_loc2_ || _loc2_)
            {
               _loc1_.paddingRight = 20;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._SchoolBookContentLeft_HGroup1_c(),this._SchoolBookContentLeft_Group4_c(),this._SchoolBookContentLeft_VGroup3_i()];
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr92);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc2_)
               {
               }
            }
            addr92:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _SchoolBookContentLeft_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.paddingLeft = 10;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._SchoolBookContentLeft_SpecialistSlotComponent1_i(),this._SchoolBookContentLeft_VGroup2_c()];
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
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_SpecialistSlotComponent1_i() : SpecialistSlotComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpecialistSlotComponent = new SpecialistSlotComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.top = 10;
               if(_loc3_)
               {
                  _loc1_.id = "professionalSlot";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        §§goto(addr84);
                     }
                  }
               }
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr74:
            this.professionalSlot = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr84);
         }
         addr84:
         BindingManager.executeBindings(this,"professionalSlot",this.professionalSlot);
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
               }
               addr79:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._SchoolBookContentLeft_HeaderComponentSmall1_i(),this._SchoolBookContentLeft_Group2_c(),this._SchoolBookContentLeft_Group3_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr79);
         }
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_HeaderComponentSmall1_i() : HeaderComponentSmall
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HeaderComponentSmall = new HeaderComponentSmall();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "informationHeader";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr68);
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr58:
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr68);
            }
            §§goto(addr73);
         }
         addr68:
         this.informationHeader = _loc1_;
         if(!_loc3_)
         {
            addr73:
            BindingManager.executeBindings(this,"informationHeader",this.informationHeader);
         }
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            _loc1_.mxmlContent = [this._SchoolBookContentLeft_List1_i()];
            §§goto(addr37);
         }
         _loc1_.height = 100;
         if(!_loc2_)
         {
            addr37:
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     addr66:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _SchoolBookContentLeft_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.left = 14;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.top = 4;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.itemRenderer = this._SchoolBookContentLeft_ClassFactory1_c();
                        if(_loc2_)
                        {
                        }
                        addr112:
                        this.characterList = _loc1_;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr123);
                     }
                  }
                  addr85:
                  _loc1_.id = "characterList";
                  if(_loc3_)
                  {
                     addr90:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                        addr123:
                        return _loc1_;
                     }
                     §§goto(addr112);
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     §§goto(addr112);
                  }
               }
            }
            _loc1_.setStyle("horizontalScrollPolicy","off");
            if(!_loc2_)
            {
               _loc1_.setStyle("skinClass",VScrollItemSkin);
               if(_loc2_)
               {
               }
               §§goto(addr90);
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"characterList",this.characterList);
         §§goto(addr112);
      }
      
      private function _SchoolBookContentLeft_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_ || _loc2_)
         {
            _loc1_.generator = ScrollTextItemRenderer;
         }
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._SchoolBookContentLeft_HeaderComponentSmall2_i(),this._SchoolBookContentLeft_LocaLabel1_i()];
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
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_HeaderComponentSmall2_i() : HeaderComponentSmall
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HeaderComponentSmall = new HeaderComponentSmall();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "operationsHeader";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr79);
            }
            this.operationsHeader = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"operationsHeader",this.operationsHeader);
         addr79:
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalCenter = 1;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.right = 30;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr104);
            }
            _loc1_.styleName = "schoolBookText";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "operationsLeftLabel";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr104);
            }
            §§goto(addr99);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr99:
            this.operationsLeftLabel = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr104);
         }
         addr104:
         BindingManager.executeBindings(this,"operationsLeftLabel",this.operationsLeftLabel);
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.bottom = 0;
               if(_loc2_)
               {
                  _loc1_.paddingLeft = 20;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.paddingBottom = 10;
                     if(!_loc3_)
                     {
                        _loc1_.gap = 0;
                        if(_loc2_)
                        {
                           _loc1_.mxmlContent = [this._SchoolBookContentLeft_Group5_c(),this._SchoolBookContentLeft_StatsProgressbar1_i(),this._SchoolBookContentLeft_StatsProgressbar2_i(),this._SchoolBookContentLeft_StatsProgressbar3_i()];
                           if(_loc3_ && _loc2_)
                           {
                           }
                        }
                        addr116:
                        BindingManager.executeBindings(this,"statsGroup",this.statsGroup);
                     }
                  }
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr116);
                  }
                  addr111:
                  this.statsGroup = _loc1_;
                  if(!_loc3_)
                  {
                     §§goto(addr116);
                  }
               }
               §§goto(addr122);
            }
            _loc1_.document = this;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr111);
            }
            §§goto(addr116);
         }
         _loc1_.id = "statsGroup";
         if(_loc2_)
         {
            §§goto(addr84);
         }
         addr122:
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._SchoolBookContentLeft_HeaderComponentSmall3_c(),this._SchoolBookContentLeft_LocaLabel2_i(),this._SchoolBookContentLeft_LocaLabel3_i(),this._SchoolBookContentLeft_BriskImageDynaLib2_i()];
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
      
      private function _SchoolBookContentLeft_HeaderComponentSmall3_c() : HeaderComponentSmall
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HeaderComponentSmall = new HeaderComponentSmall();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr63);
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.left = 40;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.styleName = "emergencySuccessBarLabel";
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.id = "statsLabel";
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr99);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr99);
         }
         BindingManager.executeBindings(this,"statsLabel",this.statsLabel);
         addr99:
         this.statsLabel = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.right = 30;
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 1;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.styleName = "schoolBookText";
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr61:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr88);
               }
               §§goto(addr78);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               addr78:
               this.skillPointsLeftLabel = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr88);
         }
         _loc1_.id = "skillPointsLeftLabel";
         if(_loc2_)
         {
            §§goto(addr61);
         }
         addr88:
         BindingManager.executeBindings(this,"skillPointsLeftLabel",this.skillPointsLeftLabel);
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaBmpSourceName = "icon_skillpoint";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.right = 4;
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.id = "statPointsBadge";
                        if(!_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                                 _loc1_.document = this;
                                 if(_loc2_ || _loc2_)
                                 {
                                 }
                              }
                           }
                        }
                        §§goto(addr104);
                     }
                  }
               }
               §§goto(addr98);
            }
         }
         this.statPointsBadge = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            addr98:
            BindingManager.executeBindings(this,"statPointsBadge",this.statPointsBadge);
            §§goto(addr104);
         }
         addr104:
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_StatsProgressbar1_i() : StatsProgressbar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StatsProgressbar = new StatsProgressbar();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.id = "bar1";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     addr73:
                     BindingManager.executeBindings(this,"bar1",this.bar1);
                  }
               }
            }
            this.bar1 = _loc1_;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr73);
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookContentLeft_StatsProgressbar2_i() : StatsProgressbar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StatsProgressbar = new StatsProgressbar();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr59:
            this.bar2 = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               addr69:
               BindingManager.executeBindings(this,"bar2",this.bar2);
            }
            §§goto(addr75);
         }
         _loc1_.id = "bar2";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr75:
                  return _loc1_;
               }
               §§goto(addr69);
            }
         }
         §§goto(addr59);
      }
      
      private function _SchoolBookContentLeft_StatsProgressbar3_i() : StatsProgressbar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StatsProgressbar = new StatsProgressbar();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.id = "bar3";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr74);
         }
         this.bar3 = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"bar3",this.bar3);
         return _loc1_;
      }
      
      public function ___SchoolBookContentLeft_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bar1() : StatsProgressbar
      {
         return this._3016318bar1;
      }
      
      public function set bar1(param1:StatsProgressbar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3016318bar1;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._3016318bar1 = param1;
                  if(!_loc3_)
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bar1",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get bar2() : StatsProgressbar
      {
         return this._3016319bar2;
      }
      
      public function set bar2(param1:StatsProgressbar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3016319bar2;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._3016319bar2 = param1;
                  if(_loc3_)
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bar2",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get bar3() : StatsProgressbar
      {
         return this._3016320bar3;
      }
      
      public function set bar3(param1:StatsProgressbar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3016320bar3;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._3016320bar3 = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bar3",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get characterList() : List
      {
         return this._1790172313characterList;
      }
      
      public function set characterList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1790172313characterList;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characterList",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1790172313characterList = param1;
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get informationHeader() : HeaderComponentSmall
      {
         return this._1846981337informationHeader;
      }
      
      public function set informationHeader(param1:HeaderComponentSmall) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1846981337informationHeader;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1846981337informationHeader = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"informationHeader",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get operationsHeader() : HeaderComponentSmall
      {
         return this._899351961operationsHeader;
      }
      
      public function set operationsHeader(param1:HeaderComponentSmall) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._899351961operationsHeader;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._899351961operationsHeader = param1;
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
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"operationsHeader",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get operationsLeftLabel() : LocaLabel
      {
         return this._1769452383operationsLeftLabel;
      }
      
      public function set operationsLeftLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1769452383operationsLeftLabel;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1769452383operationsLeftLabel = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"operationsLeftLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get professionalSlot() : SpecialistSlotComponent
      {
         return this._1795780411professionalSlot;
      }
      
      public function set professionalSlot(param1:SpecialistSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1795780411professionalSlot;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1795780411professionalSlot = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"professionalSlot",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get skillPointsLeftLabel() : LocaLabel
      {
         return this._227692281skillPointsLeftLabel;
      }
      
      public function set skillPointsLeftLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._227692281skillPointsLeftLabel;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._227692281skillPointsLeftLabel = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"skillPointsLeftLabel",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get statPointsBadge() : BriskImageDynaLib
      {
         return this._951519628statPointsBadge;
      }
      
      public function set statPointsBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._951519628statPointsBadge;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._951519628statPointsBadge = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"statPointsBadge",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get statsGroup() : VGroup
      {
         return this._151014688statsGroup;
      }
      
      public function set statsGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._151014688statsGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._151014688statsGroup = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"statsGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get statsLabel() : LocaLabel
      {
         return this._155112853statsLabel;
      }
      
      public function set statsLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._155112853statsLabel;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._155112853statsLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"statsLabel",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

