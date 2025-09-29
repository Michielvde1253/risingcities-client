package net.bigpoint.cityrama.view.departmentBook.ui.components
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
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.DepartmentProfessionalDetailInfoVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalAttributeVO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeThresholdDTO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.HeaderComponentSmall;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.StatsProgressbar;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ProgressBarComponent;
   import net.bigpoint.cityrama.view.schoolBook.ui.components.SpecialistSlotComponent;
   import net.bigpoint.cityrama.view.schoolBook.ui.events.SchoolBookEvent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ProfessionalDetailTabComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1016580566attributeOne:StatsProgressbar;
      
      private var _1971893150attributeThree:StatsProgressbar;
      
      private var _1016575472attributeTwo:StatsProgressbar;
      
      private var _719353435characteristicsComponent:ProfessionalCharacteristicsComponent;
      
      private var _1112078072fireButton:MultistateButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _1146996379levelProgressBarComponent:ProgressBarComponent;
      
      private var _843713104levelbarGroup:Group;
      
      private var _1314010559maxlevelGroup:Group;
      
      private var _1318108724maxlevelLabel:LocaLabel;
      
      private var _1795780411professionalSlot:SpecialistSlotComponent;
      
      private var _227692281skillPointsLeftLabel:LocaLabel;
      
      private var _951519628statPointsBadge:BriskImageDynaLib;
      
      private var _155112853statsLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:DepartmentProfessionalDetailInfoVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ProfessionalDetailTabComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_)
         {
            §§push(null);
            if(!_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && _loc3_))
               {
                  addr152:
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_departmentBook_ui_components_ProfessionalDetailTabComponentWatcherSetupUtil");
                  if(_loc4_ || _loc2_)
                  {
                     addr171:
                     §§push(§§newactivation());
                     if(!(_loc3_ && _loc2_))
                     {
                        addr179:
                        §§pop().§§slot[5]["init"](null);
                        if(!_loc3_)
                        {
                           addr191:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return ProfessionalDetailTabComponent[param1];
                           },bindings,watchers);
                           if(_loc4_)
                           {
                           }
                           addr261:
                           this.mxmlContent = [this._ProfessionalDetailTabComponent_HGroup1_c(),this._ProfessionalDetailTabComponent_Group2_c(),this._ProfessionalDetailTabComponent_Group8_i(),this._ProfessionalDetailTabComponent_Group9_i(),this._ProfessionalDetailTabComponent_Group13_c()];
                           if(_loc4_)
                           {
                           }
                        }
                        addr280:
                        loop0:
                        while(true)
                        {
                           §§push(§§newactivation());
                           loop1:
                           while(true)
                           {
                              §§push(§§pop().§§slot[4]);
                              loop2:
                              while(true)
                              {
                                 §§push(§§newactivation());
                                 while(§§pop() < §§pop().§§slot[1].length)
                                 {
                                    Binding(bindings[i]).execute();
                                    if(_loc3_ && Boolean(this))
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(!_loc3_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc4_ || Boolean(this))
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(_loc3_)
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc3_ && _loc3_)
                                          {
                                             break;
                                          }
                                          continue loop0;
                                       }
                                       continue;
                                    }
                                    continue loop1;
                                 }
                                 return;
                              }
                           }
                        }
                     }
                  }
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr224:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_)
                     {
                        this.percentHeight = 100;
                        if(!(_loc3_ && _loc2_))
                        {
                           addr251:
                           this.percentWidth = 100;
                           if(_loc4_ || _loc1_)
                           {
                              §§goto(addr261);
                           }
                        }
                        §§goto(addr280);
                     }
                  }
               }
               §§push(§§newactivation());
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || Boolean(this))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc3_ && _loc2_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                           super();
                           if(_loc4_ || _loc3_)
                           {
                              mx_internal::_document = this;
                              if(_loc4_ || _loc1_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    §§pop().§§slot[1] = this._ProfessionalDetailTabComponent_bindingsSetup();
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§push(§§newactivation());
                                       if(_loc4_ || _loc2_)
                                       {
                                          §§pop().§§slot[2] = [];
                                          if(_loc4_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc4_ || Boolean(this))
                                             {
                                             }
                                          }
                                          §§goto(addr224);
                                       }
                                       §§pop().§§slot[3] = this;
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    §§goto(addr171);
                                 }
                                 §§goto(addr179);
                              }
                           }
                           if(_watcherSetupUtil == null)
                           {
                              if(!_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§goto(addr152);
                                 }
                              }
                           }
                        }
                        §§goto(addr152);
                     }
                     §§goto(addr251);
                  }
               }
               §§goto(addr179);
            }
            §§goto(addr191);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr179);
      }
      
      private static function traitWillBeUnlocked(param1:ProfessionalAttributeVO) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1.traitThresholds;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc5_)
               {
                  break;
               }
               §§push(_loc2_.threshold > param1.amount);
               if(!(_loc5_ && ProfessionalDetailTabComponent))
               {
                  if(§§pop())
                  {
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        §§pop();
                        if(!(_loc6_ || Boolean(_loc2_)))
                        {
                           continue;
                        }
                        §§push(param1.amount + param1.tempMod >= _loc2_.threshold);
                        if(_loc5_)
                        {
                        }
                     }
                     §§goto(addr89);
                  }
               }
               if(§§pop())
               {
                  if(!_loc5_)
                  {
                     break;
                  }
               }
            }
            return false;
         }
         addr89:
         true;
         return §§pop();
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            ProfessionalDetailTabComponent._watcherSetupUtil = param1;
         }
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
                  if(_loc2_)
                  {
                  }
               }
            }
            return;
         }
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
      
      public function set data(param1:DepartmentProfessionalDetailInfoVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  this._isDirty = true;
                  if(_loc3_)
                  {
                     this._data = param1;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr48);
         }
         invalidateProperties();
         addr48:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               §§push(Boolean(this._data));
               if(!_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§pop();
                        if(_loc2_ || _loc1_)
                        {
                        }
                        §§goto(addr79);
                     }
                  }
                  §§goto(addr66);
               }
               addr65:
               addr66:
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
                  §§goto(addr79);
               }
               addr79:
               this.fillContent();
               return;
               §§push(§§pop());
            }
            §§push(this._isDirty);
            if(!(_loc1_ && _loc1_))
            {
               §§goto(addr65);
            }
            §§goto(addr66);
         }
         this._isDirty = false;
         if(_loc2_ || Boolean(this))
         {
         }
         §§goto(addr79);
      }
      
      private function fillContent() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.flavourText.text = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.professionalDetail.flavour");
            if(!_loc3_)
            {
               §§push(this.fireButton);
               if(_loc2_ || _loc1_)
               {
                  §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.professional.fire"));
                  if(!(_loc3_ && _loc1_))
                  {
                     §§pop().label = §§pop();
                     if(!(_loc3_ && _loc1_))
                     {
                        this.statsLabel.text = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.stats");
                        addr376:
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(this.labelDisplay);
                           §§push(LocaUtils);
                           §§push("rcl.booklayer.departmentBook");
                           if(_loc2_)
                           {
                              addr82:
                              addr246:
                              addr248:
                              §§push("");
                              if(!(_loc3_ && _loc2_))
                              {
                                 §§push(§§pop() + §§pop());
                              }
                              §§pop().text = §§pop().getString(§§pop(),§§pop(),[this._data.currentLevel]);
                              if(!_loc3_)
                              {
                                 §§push(this.fireButton);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.fireSpecialist"));
                                 }
                              }
                              §§push(this.levelProgressBarComponent);
                              §§push(LocaUtils);
                              §§push("rcl.tooltips.departmentBook");
                              §§push("rcl.tooltips.departmentBook.levelprogress");
                              §§push(this._data.nextLevelXpThreshold);
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§push(this._data);
                                 if(_loc2_)
                                 {
                                    addr296:
                                    §§push(§§pop().currentXp);
                                    if(_loc2_ || Boolean(this))
                                    {
                                       §§push(§§pop() - §§pop());
                                    }
                                    §§push(this._data.nextLevelXpThreshold);
                                    if(_loc2_)
                                    {
                                       §§push(§§pop() - this._data.lastLevelXpThreshold);
                                    }
                                    §§pop().toolTip = §§pop().getString(§§pop(),§§pop(),null);
                                    if(!_loc3_)
                                    {
                                       addr301:
                                       this.characteristicsComponent.data = this._data;
                                       if(_loc3_)
                                       {
                                       }
                                       addr361:
                                       §§push(this.skillPointsLeftLabel);
                                       if(_loc2_)
                                       {
                                          addr365:
                                          §§push(true);
                                          if(_loc2_ || Boolean(this))
                                          {
                                             §§pop().visible = §§pop();
                                             if(_loc2_)
                                             {
                                             }
                                          }
                                          addr416:
                                          this.updateBars();
                                          §§goto(addr418);
                                       }
                                       else
                                       {
                                          addr401:
                                          §§push(false);
                                       }
                                       §§pop().visible = §§pop();
                                       if(!_loc3_)
                                       {
                                          addr408:
                                          this.statPointsBadge.visible = false;
                                          §§goto(addr405);
                                       }
                                       §§goto(addr416);
                                    }
                                 }
                                 addr276:
                                 §§push(§§pop().currentXp);
                                 if(!_loc3_)
                                 {
                                    §§push(this._data);
                                    if(!_loc3_)
                                    {
                                       §§push(§§pop().lastLevelXpThreshold);
                                       if(_loc2_)
                                       {
                                          §§push(§§pop() - §§pop());
                                       }
                                    }
                                 }
                                 §§goto(addr296);
                              }
                              §§goto(addr276);
                              §§push(this._data);
                           }
                           §§goto(addr82);
                           §§push("rcl.booklayer.departmentBook.professional.step");
                        }
                        §§push(this.statPointsBadge);
                        if(_loc2_)
                        {
                           §§push(true);
                           if(!_loc3_)
                           {
                              §§pop().visible = §§pop();
                              if(_loc3_ && _loc2_)
                              {
                                 addr405:
                                 if(_loc2_ || _loc1_)
                                 {
                                 }
                                 addr418:
                                 return;
                              }
                              §§goto(addr416);
                           }
                        }
                        §§goto(addr408);
                     }
                     §§goto(addr416);
                  }
                  §§pop().toolTip = §§pop();
                  if(_loc2_ || _loc1_)
                  {
                     §§push(this.levelProgressBarComponent);
                     if(!_loc3_)
                     {
                        §§pop().progress = this._data.levelProgressScalar;
                        if(_loc2_ || _loc1_)
                        {
                           §§push(this._data);
                           if(_loc2_)
                           {
                              §§push(§§pop().currentLevel);
                              if(!_loc3_)
                              {
                                 if(§§pop() >= this._data.maxLevel)
                                 {
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       var _loc1_:Boolean;
                                       this.levelbarGroup.includeInLayout = _loc1_ = false;
                                       this.levelbarGroup.visible = _loc1_;
                                       if(_loc2_ || _loc2_)
                                       {
                                          this.maxlevelGroup.includeInLayout = _loc1_ = true;
                                          this.maxlevelGroup.visible = _loc1_;
                                          if(_loc2_ || _loc2_)
                                          {
                                          }
                                       }
                                       §§goto(addr376);
                                    }
                                    addr345:
                                    §§push(this.skillPointsLeftLabel);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§pop().text = this._data.unspentSkillPoints.toString();
                                       if(_loc2_)
                                       {
                                          §§goto(addr361);
                                       }
                                       §§goto(addr376);
                                    }
                                    §§goto(addr365);
                                 }
                                 else
                                 {
                                    this.levelbarGroup.includeInLayout = _loc1_ = true;
                                    this.levelbarGroup.visible = _loc1_;
                                    if(!_loc3_)
                                    {
                                       this.maxlevelGroup.includeInLayout = _loc1_ = false;
                                       this.maxlevelGroup.visible = _loc1_;
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          addr228:
                                          this.maxlevelLabel.text = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.maxlevelreached",[this._data.name]);
                                          if(_loc2_ || _loc2_)
                                          {
                                          }
                                       }
                                       §§goto(addr246);
                                    }
                                 }
                                 §§goto(addr408);
                              }
                              addr336:
                              if(§§pop() > 0)
                              {
                                 if(_loc2_ || _loc3_)
                                 {
                                    §§goto(addr345);
                                 }
                                 §§goto(addr376);
                              }
                              else
                              {
                                 §§push(this.skillPointsLeftLabel);
                              }
                              §§goto(addr401);
                           }
                           addr335:
                           §§goto(addr336);
                           §§push(§§pop().unspentSkillPoints);
                        }
                        §§goto(addr301);
                     }
                     §§goto(addr248);
                  }
               }
               addr310:
               §§pop().enabled = this._data.dismissIsUnlocked;
               if(!(_loc3_ && Boolean(this)))
               {
                  this.professionalSlot.data = this._data;
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr335);
                     §§push(this._data);
                  }
                  §§goto(addr365);
               }
               §§goto(addr376);
            }
            §§goto(addr310);
            §§push(this.fireButton);
         }
         this.maxlevelGroup.toolTip = LocaUtils.getString("rcl.tooltips.departmentBook","rcl.tooltips.departmentBook.maxlevel");
         if(_loc2_)
         {
            §§goto(addr228);
         }
         §§goto(addr301);
      }
      
      private function updateBars() : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:StatsProgressbar = null;
         var _loc1_:Vector.<StatsProgressbar> = new <StatsProgressbar>[this.attributeOne,this.attributeTwo,this.attributeThree];
         var _loc2_:int = 0;
         if(_loc8_ || Boolean(_loc3_))
         {
            if(this._data.attributes.length > _loc1_.length)
            {
               if(!(_loc7_ && Boolean(_loc1_)))
               {
                  throw new RamaCityError(this + "max displayed attributes currently 3");
               }
            }
         }
         for each(_loc3_ in _loc1_)
         {
            if(_loc8_)
            {
               if(this._data.attributes.length > _loc2_)
               {
                  if(_loc8_)
                  {
                     _loc3_.progress = this._data.attributes[_loc2_].progressScalar;
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        _loc3_.type = this._data.attributes[_loc2_].attributeType;
                        if(!_loc8_)
                        {
                           continue;
                        }
                     }
                  }
                  _loc3_.styleName = this._data.attributes[_loc2_].attributeType;
                  addr197:
                  if(!(_loc7_ && Boolean(_loc1_)))
                  {
                     _loc3_.visible = _loc3_.includeInLayout = true;
                     if(!_loc7_)
                     {
                        §§push(_loc3_);
                        if(_loc8_)
                        {
                           §§push(this._data);
                           if(_loc8_)
                           {
                              addr174:
                              §§pop().enablePlusClick = §§pop().unspentSkillPoints > 0;
                              addr172:
                              if(_loc8_)
                              {
                              }
                           }
                           addr163:
                           §§push(§§pop().attributes[_loc2_].progressScalar < 1);
                           if(_loc8_)
                           {
                              §§goto(addr172);
                              §§push(§§pop());
                           }
                           §§goto(addr174);
                        }
                        §§goto(addr163);
                        §§push(this._data);
                     }
                  }
               }
               else
               {
                  _loc3_.visible = _loc3_.includeInLayout = false;
                  if(_loc7_ && Boolean(_loc2_))
                  {
                     continue;
                  }
               }
               _loc2_++;
               continue;
            }
            _loc3_.addEventListener(SchoolBookEvent.SCHOOL_USE_STAT_POINT,this.onStatClick);
            if(!(_loc8_ || Boolean(_loc3_)))
            {
               continue;
            }
            §§goto(addr197);
         }
      }
      
      private function onStatClick(param1:SchoolBookEvent) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:AddSkillpointEvent = null;
         var _loc3_:ProfessionalAttributeVO = null;
         if(!_loc9_)
         {
            if(param1.currentTarget is StatsProgressbar)
            {
            }
            §§goto(addr138);
         }
         _loc2_ = new AddSkillpointEvent(AddSkillpointEvent.ADD);
         if(_loc8_)
         {
            _loc2_.attributeType = StatsProgressbar(param1.currentTarget).type;
         }
         for each(_loc3_ in this._data.attributes)
         {
            if(!(_loc9_ && Boolean(this)))
            {
               if(_loc3_.attributeType != StatsProgressbar(param1.currentTarget).type)
               {
                  continue;
               }
               if(!_loc8_)
               {
                  continue;
               }
               var _loc6_:* = _loc3_;
               §§push(_loc6_.tempMod);
               if(_loc8_)
               {
                  §§push(§§pop() + 1);
               }
               var _loc7_:* = §§pop();
               if(_loc8_)
               {
                  _loc6_.tempMod = _loc7_;
               }
               if(_loc9_)
               {
                  continue;
               }
            }
            _loc2_.sendToServerNow = traitWillBeUnlocked(_loc3_);
         }
         if(!_loc9_)
         {
            _loc2_.professionalId = this._data.profId;
            if(_loc9_ && Boolean(_loc2_))
            {
            }
            §§goto(addr138);
         }
         dispatchEvent(_loc2_);
         if(!(_loc9_ && Boolean(this)))
         {
            this.updateBars();
         }
         addr138:
      }
      
      private function handleFire() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            dispatchEvent(new Event("fireProfessional"));
         }
      }
      
      private function _ProfessionalDetailTabComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 40;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr84:
                  _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_LocaLabel1_i()];
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               _loc1_.top = -20;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        §§goto(addr84);
                     }
                  }
               }
            }
            §§goto(addr104);
         }
         _loc1_.document = this;
         addr104:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "flavorText";
            if(_loc2_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.maxDisplayedLines = 2;
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "flavourText";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr69:
                  this.flavourText = _loc1_;
                  if(!_loc2_)
                  {
                     BindingManager.executeBindings(this,"flavourText",this.flavourText);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr69);
            }
         }
         addr80:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.bottom = 45;
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_ProfessionalCharacteristicsComponent1_i(),this._ProfessionalDetailTabComponent_Group3_c()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_ProfessionalCharacteristicsComponent1_i() : ProfessionalCharacteristicsComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProfessionalCharacteristicsComponent = new ProfessionalCharacteristicsComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.id = "characteristicsComponent";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr68);
         }
         addr68:
         this.characteristicsComponent = _loc1_;
         if(_loc2_ || _loc3_)
         {
            addr78:
            BindingManager.executeBindings(this,"characteristicsComponent",this.characteristicsComponent);
         }
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.right = 0;
            if(_loc3_)
            {
            }
            §§goto(addr47);
         }
         _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_BriskImageDynaLib1_c(),this._ProfessionalDetailTabComponent_HGroup2_c()];
         if(!_loc3_)
         {
            addr47:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  addr57:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr57);
      }
      
      private function _ProfessionalDetailTabComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "quadrillepapier_professional";
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.paddingRight = 20;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.paddingLeft = 16;
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr100);
                  }
               }
               addr87:
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr100);
            }
            _loc1_.document = this;
            §§goto(addr100);
         }
         _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_SpecialistSlotComponent1_i(),this._ProfessionalDetailTabComponent_VGroup1_c()];
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr87);
         }
         addr100:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_SpecialistSlotComponent1_i() : SpecialistSlotComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpecialistSlotComponent = new SpecialistSlotComponent();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "professionalSlot";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr64:
                  this.professionalSlot = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr64);
               }
            }
            BindingManager.executeBindings(this,"professionalSlot",this.professionalSlot);
         }
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.gap = 0;
               if(_loc2_)
               {
                  _loc1_.height = 130;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_Group4_c(),this._ProfessionalDetailTabComponent_Group5_c(),this._ProfessionalDetailTabComponent_StatsProgressbar1_i(),this._ProfessionalDetailTabComponent_Group6_c(),this._ProfessionalDetailTabComponent_StatsProgressbar2_i(),this._ProfessionalDetailTabComponent_Group7_c(),this._ProfessionalDetailTabComponent_StatsProgressbar3_i()];
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr82:
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr85);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr82);
            }
         }
         addr85:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.verticalCenter = 0;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_HeaderComponentSmall1_c(),this._ProfessionalDetailTabComponent_HGroup3_c()];
                     if(!_loc3_)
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
               §§goto(addr75);
            }
         }
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_HeaderComponentSmall1_c() : HeaderComponentSmall
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HeaderComponentSmall = new HeaderComponentSmall();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.label = "";
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ && _loc3_)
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
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.paddingLeft = 10;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr95);
                  }
               }
            }
            §§goto(addr85);
         }
         _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_LocaLabel2_i(),this._ProfessionalDetailTabComponent_LocaLabel3_i(),this._ProfessionalDetailTabComponent_BriskImageDynaLib2_i()];
         if(!(_loc2_ && Boolean(this)))
         {
            addr85:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr95);
               }
            }
            §§goto(addr95);
         }
         addr95:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.styleName = "emergencySuccessBarLabel";
               if(_loc2_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(!_loc3_)
                  {
                     _loc1_.id = "statsLabel";
                     if(_loc2_ || _loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(this))
                           {
                           }
                           §§goto(addr94);
                        }
                        addr83:
                        this.statsLabel = _loc1_;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr94);
                     }
                  }
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr83);
         }
         addr88:
         BindingManager.executeBindings(this,"statsLabel",this.statsLabel);
         addr94:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.right = 30;
            if(_loc2_ || _loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc2_)
               {
                  _loc1_.styleName = "schoolBookText";
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr66);
            }
         }
         _loc1_.id = "skillPointsLeftLabel";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr66:
                  _loc1_.document = this;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr83:
                     this.skillPointsLeftLabel = _loc1_;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     §§goto(addr99);
                  }
                  BindingManager.executeBindings(this,"skillPointsLeftLabel",this.skillPointsLeftLabel);
                  addr99:
                  return _loc1_;
               }
            }
         }
         §§goto(addr83);
      }
      
      private function _ProfessionalDetailTabComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "icon_skillpoint";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr56);
         }
         _loc1_.right = 4;
         if(_loc2_)
         {
            _loc1_.id = "statPointsBadge";
            if(_loc2_)
            {
               addr56:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     addr66:
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr93);
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr66);
         }
         addr83:
         this.statPointsBadge = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            addr93:
            BindingManager.executeBindings(this,"statPointsBadge",this.statPointsBadge);
         }
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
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
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_StatsProgressbar1_i() : StatsProgressbar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StatsProgressbar = new StatsProgressbar();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.enableDividerGroup = true;
               if(_loc2_)
               {
                  _loc1_.enablePlusClick = false;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.id = "attributeOne";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           §§goto(addr94);
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr94);
               }
            }
         }
         this.attributeOne = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"attributeOne",this.attributeOne);
         }
         addr94:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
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
      
      private function _ProfessionalDetailTabComponent_StatsProgressbar2_i() : StatsProgressbar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StatsProgressbar = new StatsProgressbar();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.enableDividerGroup = true;
               if(_loc2_)
               {
                  _loc1_.enablePlusClick = false;
                  if(_loc3_)
                  {
                  }
                  addr53:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               _loc1_.id = "attributeTwo";
               if(!_loc3_)
               {
                  §§goto(addr53);
               }
               §§goto(addr74);
            }
            §§goto(addr68);
         }
         this.attributeTwo = _loc1_;
         if(_loc2_)
         {
            addr68:
            BindingManager.executeBindings(this,"attributeTwo",this.attributeTwo);
            §§goto(addr74);
         }
         addr74:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group7_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_StatsProgressbar3_i() : StatsProgressbar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StatsProgressbar = new StatsProgressbar();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.enableDividerGroup = true;
               if(_loc3_ || Boolean(this))
               {
               }
               addr94:
               BindingManager.executeBindings(this,"attributeThree",this.attributeThree);
            }
            _loc1_.enablePlusClick = false;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "attributeThree";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr94);
                  }
               }
            }
            this.attributeThree = _loc1_;
            if(_loc3_)
            {
               §§goto(addr94);
            }
         }
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group8_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.visible = false;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr52);
         }
         _loc1_.includeInLayout = false;
         if(!(_loc2_ && _loc3_))
         {
            addr52:
            _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_BriskImageDynaLib3_c(),this._ProfessionalDetailTabComponent_LocaLabel4_i()];
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "maxlevelGroup";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr109);
                  }
                  addr98:
                  this.maxlevelGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr109);
               }
            }
            BindingManager.executeBindings(this,"maxlevelGroup",this.maxlevelGroup);
            addr109:
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _ProfessionalDetailTabComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "maxlevel";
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
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.left = 0;
                     if(_loc3_)
                     {
                     }
                     addr98:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                           §§goto(addr131);
                        }
                     }
                  }
                  addr120:
                  this.maxlevelLabel = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr131);
               }
               addr125:
               BindingManager.executeBindings(this,"maxlevelLabel",this.maxlevelLabel);
               §§goto(addr131);
            }
            addr72:
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.setStyle("verticalAlign","middle");
               if(!_loc2_)
               {
                  §§goto(addr88);
               }
               §§goto(addr120);
            }
            §§goto(addr125);
         }
         _loc1_.styleName = "progressBarLabel";
         if(_loc3_ || _loc2_)
         {
            §§goto(addr72);
         }
         addr88:
         _loc1_.id = "maxlevelLabel";
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr98);
         }
         addr131:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group9_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 70;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.top = 24;
                  if(_loc3_)
                  {
                  }
               }
            }
            addr88:
            BindingManager.executeBindings(this,"levelbarGroup",this.levelbarGroup);
            §§goto(addr94);
         }
         _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_StickyNoteComponent1_c(),this._ProfessionalDetailTabComponent_VGroup2_c()];
         if(!_loc2_)
         {
            _loc1_.id = "levelbarGroup";
            if(_loc2_)
            {
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr94:
               return _loc1_;
            }
         }
         this.levelbarGroup = _loc1_;
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         §§goto(addr88);
      }
      
      private function _ProfessionalDetailTabComponent_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc2_)
         {
            _loc1_.tapeRight = true;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.tapeLeft = true;
               if(!_loc2_)
               {
                  _loc1_.styleName = "blue";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr99:
                  _loc1_.document = this;
               }
               _loc1_.percentWidth = 100;
               if(_loc2_ && _loc2_)
               {
               }
               addr94:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr99);
                  }
               }
            }
            _loc1_.height = 80;
            if(!_loc2_)
            {
               _loc1_.bottom = -6;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.right = 0;
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr94);
                  }
                  §§goto(addr99);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.paddingLeft = 25;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr101);
            }
            §§goto(addr67);
         }
         _loc1_.paddingRight = 25;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.paddingTop = 10;
            if(_loc3_)
            {
               _loc1_.paddingBottom = 10;
               if(_loc3_)
               {
                  addr67:
                  _loc1_.gap = 2;
                  if(!_loc2_)
                  {
                     addr79:
                     _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_Group10_c(),this._ProfessionalDetailTabComponent_Group11_c()];
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr98);
                  }
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr98:
                        _loc1_.document = this;
                        §§goto(addr101);
                     }
                  }
                  §§goto(addr101);
               }
               addr101:
               return _loc1_;
            }
            §§goto(addr79);
         }
         §§goto(addr67);
      }
      
      private function _ProfessionalDetailTabComponent_Group10_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.right = 34;
            if(_loc3_ || _loc3_)
            {
               _loc1_.left = 10;
               if(_loc3_)
               {
               }
            }
            §§goto(addr52);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr52);
         }
         addr52:
         _loc1_.percentHeight = 100;
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_HGroup4_c(),this._ProfessionalDetailTabComponent_LocaLabel5_i()];
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_BriskImageDynaLib4_c(),this._ProfessionalDetailTabComponent_BriskImageDynaLib5_c(),this._ProfessionalDetailTabComponent_BriskImageDynaLib6_c()];
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         addr93:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.dynaBmpSourceName = "bluemarker_small_left";
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr46);
               }
            }
         }
         addr46:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_middle";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr66);
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "bluemarker_small_right";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr88);
            }
            _loc1_.left = 6;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.styleName = "departmentSecurityLabel";
               if(_loc3_ && _loc2_)
               {
               }
               addr76:
               _loc1_.id = "labelDisplay";
               if(!_loc3_)
               {
                  addr88:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr103);
                  }
                  this.labelDisplay = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr103);
               }
            }
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr76);
            }
            §§goto(addr103);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr88);
         }
         addr103:
         BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group11_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            addr67:
            _loc1_.document = this;
            §§goto(addr70);
         }
         _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_VGroup3_c(),this._ProfessionalDetailTabComponent_BriskImageDynaLib7_c()];
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            addr70:
            return _loc1_;
         }
         §§goto(addr67);
      }
      
      private function _ProfessionalDetailTabComponent_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_Group12_c()];
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr48);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr48);
            }
         }
         addr48:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_Group12_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_ProgressBarComponent1_i()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr42);
            }
         }
         _loc1_.document = this;
         addr42:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_ProgressBarComponent1_i() : ProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ProgressBarComponent = new ProgressBarComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.label = "";
            if(!_loc2_)
            {
               _loc1_.dividerCount = 5;
               if(_loc3_)
               {
                  _loc1_.width = 670;
                  if(_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_)
                     {
                        _loc1_.progress = 0;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr67);
               }
               _loc1_.id = "levelProgressBarComponent";
               if(_loc3_)
               {
                  addr67:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr105);
                  }
                  this.levelProgressBarComponent = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr105);
            }
         }
         BindingManager.executeBindings(this,"levelProgressBarComponent",this.levelProgressBarComponent);
         addr105:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "upgrade_icon";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.left = -5;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr76);
               }
            }
            §§goto(addr68);
         }
         _loc1_.top = -5;
         if(_loc2_)
         {
            addr68:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr73:
                  _loc1_.document = this;
               }
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ProfessionalDetailTabComponent_Group13_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.bottom = 6;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_HGroup5_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr69);
            }
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._ProfessionalDetailTabComponent_MultistateButton1_i()];
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr75);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr75);
            }
         }
         addr75:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProfessionalDetailTabComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "abort";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.width = 205;
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(!_loc3_)
                  {
                     _loc1_.imageNameLeft = "button_icon_no";
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.libNameLeft = "gui_popups_FriendBook";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.addEventListener("click",this.__fireButton_click);
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "fireButton";
                     if(_loc2_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr116);
               }
               addr100:
               this.fireButton = _loc1_;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr116);
            }
            BindingManager.executeBindings(this,"fireButton",this.fireButton);
            §§goto(addr116);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr100);
         }
         addr116:
         return _loc1_;
      }
      
      public function __fireButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleFire();
         }
      }
      
      private function _ProfessionalDetailTabComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§newactivation());
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_)
                  {
                     §§pop()[0] = new Binding(this,function():BriskDynaVo
                     {
                        return new BriskDynaVo("gui_popups_emergencyBook","infrabar_divider");
                     },null,"levelProgressBarComponent.dividerAsset");
                  }
                  §§goto(addr65);
               }
            }
            §§push(§§newactivation());
         }
         addr65:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get attributeOne() : StatsProgressbar
      {
         return this._1016580566attributeOne;
      }
      
      public function set attributeOne(param1:StatsProgressbar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1016580566attributeOne;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1016580566attributeOne = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attributeOne",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get attributeThree() : StatsProgressbar
      {
         return this._1971893150attributeThree;
      }
      
      public function set attributeThree(param1:StatsProgressbar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1971893150attributeThree;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr72);
         }
         this._1971893150attributeThree = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attributeThree",_loc2_,param1));
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get attributeTwo() : StatsProgressbar
      {
         return this._1016575472attributeTwo;
      }
      
      public function set attributeTwo(param1:StatsProgressbar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1016575472attributeTwo;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1016575472attributeTwo = param1;
                  if(_loc4_ && Boolean(param1))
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attributeTwo",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get characteristicsComponent() : ProfessionalCharacteristicsComponent
      {
         return this._719353435characteristicsComponent;
      }
      
      public function set characteristicsComponent(param1:ProfessionalCharacteristicsComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._719353435characteristicsComponent;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._719353435characteristicsComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characteristicsComponent",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get fireButton() : MultistateButton
      {
         return this._1112078072fireButton;
      }
      
      public function set fireButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1112078072fireButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fireButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1112078072fireButton = param1;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._1184053038labelDisplay = param1;
         if(_loc4_ || _loc3_)
         {
            §§goto(addr54);
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelProgressBarComponent() : ProgressBarComponent
      {
         return this._1146996379levelProgressBarComponent;
      }
      
      public function set levelProgressBarComponent(param1:ProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1146996379levelProgressBarComponent;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1146996379levelProgressBarComponent = param1;
                  if(_loc3_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelProgressBarComponent",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelbarGroup() : Group
      {
         return this._843713104levelbarGroup;
      }
      
      public function set levelbarGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._843713104levelbarGroup;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._843713104levelbarGroup = param1;
                  if(_loc3_ || Boolean(this))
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelbarGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get maxlevelGroup() : Group
      {
         return this._1314010559maxlevelGroup;
      }
      
      public function set maxlevelGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1314010559maxlevelGroup;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1314010559maxlevelGroup = param1;
                  if(!(_loc3_ && _loc3_))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"maxlevelGroup",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get maxlevelLabel() : LocaLabel
      {
         return this._1318108724maxlevelLabel;
      }
      
      public function set maxlevelLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1318108724maxlevelLabel;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1318108724maxlevelLabel = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"maxlevelLabel",_loc2_,param1));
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
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr64:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"professionalSlot",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1795780411professionalSlot = param1;
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr58);
         }
         §§goto(addr64);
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._227692281skillPointsLeftLabel = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"skillPointsLeftLabel",_loc2_,param1));
         addr73:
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
               if(_loc3_ || Boolean(param1))
               {
                  this._951519628statPointsBadge = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"statPointsBadge",_loc2_,param1));
                  }
               }
            }
         }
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr68);
         }
         this._155112853statsLabel = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"statsLabel",_loc2_,param1));
               }
            }
         }
         addr68:
      }
   }
}

