package net.bigpoint.cityrama.view.schoolBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.schoolBook.vo.EducationAttributeVo;
   import net.bigpoint.cityrama.model.schoolBook.vo.SchoolBookVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeThresholdDTO;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.StatsProgressbar;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.AddSkillpointEvent;
   import net.bigpoint.cityrama.view.schoolBook.ui.events.SchoolBookEvent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class SchoolBook extends PaperPopupWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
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
      
      private var _389389280contentLeft:SchoolBookContentLeft;
      
      private var _819495203contentRight:SchoolBookEducationContentRight;
      
      private var _1396691625contentRightEducationFinished:SchoolBookEducationFinishedContentRight;
      
      private var _217608008contentRightFinishedNoDepartment:SchoolBookNotAssignableContentRight;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:SchoolBookVo;
      
      private var _dataIsDirty:Boolean;
      
      public function SchoolBook()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.styleName = "school";
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr81);
         }
         this.mxmlContentFactory = new DeferredInstanceFromFunction(this._SchoolBook_Array1_c);
         if(_loc2_ || _loc1_)
         {
            this.addEventListener("creationComplete",this.___SchoolBook_PaperPopupWindow1_creationComplete);
         }
         addr81:
      }
      
      private static function traitWillBeUnlocked(param1:EducationAttributeVo) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1.traitThresholds;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc6_)
               {
                  addr84:
                  §§push(_loc2_.threshold > param1.amount);
                  if(_loc5_)
                  {
                     if(§§pop())
                     {
                        if(_loc5_ || SchoolBook)
                        {
                           §§pop();
                           if(_loc5_ || Boolean(_loc2_))
                           {
                           }
                           addr92:
                           §§push(true);
                           break;
                        }
                     }
                  }
                  if(!§§pop())
                  {
                     continue;
                  }
                  if(!(_loc5_ || SchoolBook))
                  {
                     continue;
                  }
                  §§goto(addr92);
               }
               §§push(param1.amount + param1.tempMod >= _loc2_.threshold);
               if(!(_loc6_ && SchoolBook))
               {
                  §§goto(addr84);
               }
               break;
            }
            return false;
         }
         return §§pop();
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && _loc3_)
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
         if(_loc2_ || _loc1_)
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
            title = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.title");
            if(!(_loc1_ && Boolean(this)))
            {
               this.contentLeft.addEventListener(SchoolBookEvent.SCHOOL_USE_STAT_POINT,this.onStatClick);
            }
         }
      }
      
      public function set data(param1:SchoolBookVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc2_)
               {
               }
               addr41:
               invalidateProperties();
            }
            §§goto(addr43);
         }
         this._data = param1;
         if(_loc3_)
         {
            this._dataIsDirty = true;
            if(!_loc2_)
            {
               §§goto(addr41);
            }
         }
         addr43:
      }
      
      public function set instantFinishData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.contentRight.instantFinishData = param1;
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super.commitProperties();
            if(_loc2_)
            {
               §§push(this._dataIsDirty);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        this._dataIsDirty = false;
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(this.contentLeft);
                           if(_loc2_)
                           {
                              §§push(this._data);
                              if(_loc2_)
                              {
                                 §§pop().educationFinished = §§pop().educationIsFinished;
                                 if(_loc2_)
                                 {
                                    §§push(this.contentLeft);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§push(this._data);
                                       if(_loc2_)
                                       {
                                       }
                                       addr91:
                                       §§pop().attributes = §§pop().attributes;
                                       if(!(_loc3_ && _loc1_))
                                       {
                                          §§push(this.contentRight);
                                          if(_loc2_)
                                          {
                                             §§push(this._data);
                                             if(_loc2_ || _loc1_)
                                             {
                                                §§push(§§pop().skillPointsToAdd);
                                                if(_loc2_)
                                                {
                                                   §§push(§§pop() == 0);
                                                   if(_loc2_)
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         if(_loc2_ || Boolean(this))
                                                         {
                                                            §§pop();
                                                            if(_loc2_)
                                                            {
                                                               addr298:
                                                               §§push(this._data);
                                                               if(!_loc3_)
                                                               {
                                                                  §§push(§§pop().progressInfo);
                                                                  if(_loc2_ || _loc1_)
                                                                  {
                                                                     §§push(§§pop().waitingForStart);
                                                                     if(_loc2_)
                                                                     {
                                                                     }
                                                                     addr301:
                                                                     §§pop().hasEnoughPoints = §§pop();
                                                                     if(_loc2_ || _loc3_)
                                                                     {
                                                                     }
                                                                  }
                                                                  addr347:
                                                                  §§pop().harvestValues = §§pop();
                                                                  if(_loc2_ || _loc2_)
                                                                  {
                                                                     addr355:
                                                                     §§push(this.contentRightEducationFinished);
                                                                     if(_loc2_ || _loc1_)
                                                                     {
                                                                        §§push(this._data);
                                                                        if(!_loc3_)
                                                                        {
                                                                           §§pop().data = §§pop().departmentData;
                                                                           if(!(_loc3_ && _loc3_))
                                                                           {
                                                                              addr608:
                                                                              §§push(this.contentRightEducationFinished);
                                                                              if(_loc2_)
                                                                              {
                                                                                 §§push(this._data);
                                                                              }
                                                                              var _loc1_:*;
                                                                              this.contentRightEducationFinished.includeInLayout = _loc1_ = false;
                                                                              §§pop().visible = _loc1_;
                                                                              if(_loc3_ && _loc2_)
                                                                              {
                                                                              }
                                                                           }
                                                                        }
                                                                        §§pop().studentData = §§pop().assignedProfessional;
                                                                        if(_loc2_)
                                                                        {
                                                                        }
                                                                        addr457:
                                                                        §§push(this.flavorText);
                                                                        if(_loc2_)
                                                                        {
                                                                           addr653:
                                                                           §§push(LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.flavorTextFinished"));
                                                                           if(_loc2_)
                                                                           {
                                                                              §§pop().text = §§pop();
                                                                              addr585:
                                                                              if(!_loc3_)
                                                                              {
                                                                                 addr631:
                                                                                 §§push(this.contentRightFinishedNoDepartment);
                                                                                 if(!_loc3_)
                                                                                 {
                                                                                    addr633:
                                                                                    §§push(this.contentRightFinishedNoDepartment);
                                                                                    if(!(_loc3_ && _loc1_))
                                                                                    {
                                                                                       §§push(this._data.emergencyFeatureDisabled);
                                                                                       if(_loc2_)
                                                                                       {
                                                                                          §§push(§§pop());
                                                                                          if(_loc2_ || _loc2_)
                                                                                          {
                                                                                             _loc1_ = §§pop();
                                                                                             addr636:
                                                                                             if(_loc2_ || _loc3_)
                                                                                             {
                                                                                                §§pop().includeInLayout = §§pop();
                                                                                                if(!(_loc3_ && _loc2_))
                                                                                                {
                                                                                                   addr638:
                                                                                                   §§push(_loc1_);
                                                                                                   if(!(_loc3_ && _loc2_))
                                                                                                   {
                                                                                                      if(!_loc3_)
                                                                                                      {
                                                                                                         §§pop().visible = §§pop();
                                                                                                         if(!(_loc3_ && Boolean(this)))
                                                                                                         {
                                                                                                            §§push(this.contentRightEducationFinished);
                                                                                                            if(_loc2_)
                                                                                                            {
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr608);
                                                                                                      }
                                                                                                      addr639:
                                                                                                      §§pop().visible = §§pop();
                                                                                                      if(!(_loc3_ && Boolean(this)))
                                                                                                      {
                                                                                                         addr647:
                                                                                                         §§push(this.flavorText);
                                                                                                      }
                                                                                                   }
                                                                                                   §§goto(addr639);
                                                                                                }
                                                                                                addr637:
                                                                                                §§goto(addr638);
                                                                                                §§push(_loc1_);
                                                                                             }
                                                                                             §§pop().includeInLayout = §§pop();
                                                                                             §§goto(addr637);
                                                                                          }
                                                                                          addr635:
                                                                                          _loc1_ = §§pop();
                                                                                          §§goto(addr636);
                                                                                       }
                                                                                       addr634:
                                                                                       §§goto(addr635);
                                                                                       §§push(§§pop());
                                                                                    }
                                                                                    §§goto(addr634);
                                                                                    §§push(false);
                                                                                 }
                                                                                 §§goto(addr633);
                                                                                 §§push(this.contentRightFinishedNoDepartment);
                                                                              }
                                                                           }
                                                                           §§pop().text = §§pop();
                                                                        }
                                                                        §§goto(addr653);
                                                                        §§push(LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.flavorText"));
                                                                     }
                                                                     §§push(this.contentRightEducationFinished);
                                                                     if(_loc2_)
                                                                     {
                                                                        §§push(this._data.emergencyFeatureDisabled);
                                                                        if(_loc2_ || _loc3_)
                                                                        {
                                                                           §§push(!§§pop());
                                                                           if(!_loc3_)
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(!_loc3_)
                                                                              {
                                                                                 _loc1_ = §§pop();
                                                                                 if(!_loc3_)
                                                                                 {
                                                                                    §§pop().includeInLayout = §§pop();
                                                                                    if(!(_loc3_ && _loc3_))
                                                                                    {
                                                                                       §§push(_loc1_);
                                                                                       if(!(_loc3_ && _loc1_))
                                                                                       {
                                                                                          if(_loc2_ || _loc2_)
                                                                                          {
                                                                                             §§pop().visible = §§pop();
                                                                                             if(_loc2_)
                                                                                             {
                                                                                                §§goto(addr585);
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                           §§goto(addr608);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr608);
                                                                     }
                                                                  }
                                                                  §§goto(addr608);
                                                                  §§push(this.contentRightEducationFinished);
                                                               }
                                                               §§push(§§pop().educationPointsAvailable);
                                                               if(!_loc3_)
                                                               {
                                                                  §§goto(addr301);
                                                               }
                                                               §§pop().hasEnoughDextro = §§pop();
                                                               if(!_loc3_)
                                                               {
                                                                  addr588:
                                                                  §§push(this.contentRight);
                                                                  if(!(_loc3_ && Boolean(this)))
                                                                  {
                                                                     addr346:
                                                                     §§goto(addr347);
                                                                     §§push(this._data.progressInfo);
                                                                  }
                                                                  this.contentRight.includeInLayout = _loc1_ = true;
                                                                  §§pop().visible = _loc1_;
                                                                  if(_loc2_ || Boolean(this))
                                                                  {
                                                                     §§goto(addr347);
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         §§push(!§§pop());
                                                         if(_loc3_)
                                                         {
                                                         }
                                                      }
                                                      §§pop().noMoreStepsAvailable = §§pop();
                                                      if(!_loc3_)
                                                      {
                                                         addr153:
                                                         §§push(this.contentRight);
                                                         if(_loc2_ || Boolean(this))
                                                         {
                                                            §§push(this._data);
                                                            if(!(_loc3_ && Boolean(this)))
                                                            {
                                                               §§push(§§pop().progressInfo);
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  §§push(§§pop().waitingForStart);
                                                                  if(_loc2_ || Boolean(this))
                                                                  {
                                                                     §§push(!§§pop());
                                                                     if(_loc3_)
                                                                     {
                                                                     }
                                                                  }
                                                                  §§pop().educationRunning = §§pop();
                                                                  if(!_loc3_)
                                                                  {
                                                                     §§push(this.contentRight);
                                                                     if(_loc2_ || _loc3_)
                                                                     {
                                                                        §§push(this._data);
                                                                        if(_loc2_)
                                                                        {
                                                                        }
                                                                        addr230:
                                                                        §§pop().stepDuration = §§pop().duration;
                                                                        if(_loc2_ || _loc2_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  addr407:
                                                                  §§push(this._data.educationIsFinished);
                                                               }
                                                               §§goto(addr347);
                                                            }
                                                            §§push(§§pop().skillPointsToAdd);
                                                            if(_loc3_)
                                                            {
                                                            }
                                                            addr277:
                                                            §§pop().educationPriceDextro = §§pop();
                                                            if(_loc2_)
                                                            {
                                                               §§push(this.contentRight);
                                                               if(!(_loc3_ && Boolean(this)))
                                                               {
                                                                  addr289:
                                                                  §§push(this._data);
                                                                  if(!(_loc3_ && _loc1_))
                                                                  {
                                                                     §§goto(addr298);
                                                                  }
                                                                  §§goto(addr346);
                                                               }
                                                            }
                                                            §§goto(addr647);
                                                         }
                                                         §§goto(addr588);
                                                      }
                                                      §§goto(addr608);
                                                   }
                                                   addr454:
                                                   §§pop().visible = §§pop();
                                                   if(_loc2_)
                                                   {
                                                      §§goto(addr457);
                                                   }
                                                   §§goto(addr647);
                                                }
                                                §§pop().setNextSkillPoints(§§pop());
                                                if(_loc2_ || Boolean(this))
                                                {
                                                }
                                                §§goto(addr355);
                                             }
                                             addr252:
                                             §§push(§§pop().pointCost);
                                             if(!_loc3_)
                                             {
                                                §§pop().educationPrice = §§pop();
                                                if(_loc2_ || Boolean(this))
                                                {
                                                   §§push(this.contentRight);
                                                   if(_loc2_ || Boolean(this))
                                                   {
                                                      §§push(this._data);
                                                      if(!_loc3_)
                                                      {
                                                         §§push(§§pop().dextroCost);
                                                      }
                                                      §§goto(addr346);
                                                   }
                                                }
                                             }
                                             §§goto(addr277);
                                          }
                                          addr313:
                                          §§push(this._data);
                                          if(_loc2_)
                                          {
                                             addr324:
                                             §§push(§§pop().dextroAvailable);
                                             if(_loc2_ || _loc2_)
                                             {
                                                §§goto(addr298);
                                             }
                                             §§goto(addr454);
                                          }
                                          §§goto(addr346);
                                       }
                                    }
                                 }
                                 addr622:
                                 §§goto(addr631);
                                 §§push(this.contentRightFinishedNoDepartment);
                              }
                              §§pop().studentData = §§pop().student;
                              if(!_loc3_)
                              {
                                 §§push(this.contentLeft);
                                 if(!_loc3_)
                                 {
                                    §§push(this._data);
                                    if(!(_loc3_ && _loc1_))
                                    {
                                       §§pop().skillPointsAvailable = §§pop().skillPointsLeft;
                                       if(!_loc3_)
                                       {
                                          §§push(this.contentLeft);
                                       }
                                       §§goto(addr355);
                                    }
                                    §§goto(addr91);
                                 }
                              }
                              §§goto(addr153);
                           }
                           §§goto(addr91);
                           §§push(this._data);
                        }
                        §§push(this.contentRightFinishedNoDepartment);
                        if(_loc2_ || _loc2_)
                        {
                           §§pop().data = this._data.assignedProfessional;
                           if(_loc2_ || _loc2_)
                           {
                              §§goto(addr407);
                           }
                           addr413:
                           §§push(this.contentRight);
                           if(!(_loc3_ && _loc3_))
                           {
                              addr422:
                              §§push(this.contentRight);
                              if(_loc2_ || _loc3_)
                              {
                                 §§push(false);
                                 if(!_loc3_)
                                 {
                                    §§push(§§pop());
                                    if(!_loc3_)
                                    {
                                       _loc1_ = §§pop();
                                       if(!_loc3_)
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(_loc2_)
                                          {
                                             §§push(_loc1_);
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                if(_loc2_)
                                                {
                                                   §§goto(addr454);
                                                }
                                                §§goto(addr622);
                                             }
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                           §§goto(addr588);
                        }
                        §§goto(addr631);
                     }
                     §§push(this.contentRight);
                     if(!_loc3_)
                     {
                        §§goto(addr313);
                     }
                     §§goto(addr422);
                  }
                  return;
               }
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     §§goto(addr413);
                  }
                  §§goto(addr631);
               }
               else
               {
                  §§push(this.contentRight);
               }
               §§goto(addr588);
            }
            §§push(this.contentRight);
            if(!_loc3_)
            {
               §§push(this._data);
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr230);
               }
               §§goto(addr324);
            }
            addr243:
            §§push(this._data);
            if(_loc2_ || _loc1_)
            {
               §§goto(addr252);
            }
            §§goto(addr298);
         }
         §§push(this.contentRight);
         if(_loc2_)
         {
            §§goto(addr243);
         }
         §§goto(addr289);
      }
      
      private function onStatClick(param1:SchoolBookEvent) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:AddSkillpointEvent = null;
         var _loc3_:EducationAttributeVo = null;
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            if(param1.target is StatsProgressbar)
            {
            }
            §§goto(addr188);
         }
         _loc2_ = new AddSkillpointEvent(AddSkillpointEvent.ADD);
         if(_loc9_)
         {
            _loc2_.attributeType = StatsProgressbar(param1.target).type;
         }
         for each(_loc3_ in this._data.attributes)
         {
            if(!_loc8_)
            {
               if(_loc3_.attributeType == StatsProgressbar(param1.target).type)
               {
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     var _loc6_:* = _loc3_;
                     §§push(_loc6_.tempMod);
                     if(!_loc8_)
                     {
                        §§push(§§pop() + 1);
                     }
                     var _loc7_:* = §§pop();
                     if(!(_loc8_ && Boolean(this)))
                     {
                        _loc6_.tempMod = _loc7_;
                     }
                     if(!_loc9_)
                     {
                        continue;
                     }
                     _loc2_.sendToServerNow = traitWillBeUnlocked(_loc3_);
                     if(!(_loc9_ || Boolean(_loc3_)))
                     {
                        continue;
                     }
                  }
                  addr142:
                  _loc2_.sendToServerNow = true;
               }
               continue;
            }
            if(_loc3_.amount + _loc3_.tempMod < _loc3_.maxCap)
            {
               continue;
            }
            if(!(_loc9_ || Boolean(this)))
            {
               continue;
            }
            StatsProgressbar(param1.target).enablePlusClick = false;
            if(!_loc9_)
            {
               continue;
            }
            §§goto(addr142);
         }
         if(_loc9_ || Boolean(this))
         {
            _loc2_.professionalId = this._data.student.professionalId;
            if(_loc9_ || Boolean(this))
            {
            }
            §§goto(addr186);
         }
         dispatchEvent(_loc2_);
         if(_loc9_ || Boolean(_loc3_))
         {
            addr186:
            this.updateBars();
            §§goto(addr188);
         }
         addr188:
      }
      
      private function updateBars() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.contentLeft.attributes = this._data.attributes;
         }
      }
      
      private function _SchoolBook_Array1_c() : Array
      {
         return [this._SchoolBook_VGroup1_c(),this._SchoolBook_BriskMCDynaLib1_c()];
      }
      
      private function _SchoolBook_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                     _loc1_.verticalAlign = "top";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.paddingTop = 20;
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                  }
                  addr98:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
                  §§goto(addr106);
               }
            }
            _loc1_.gap = -10;
            if(_loc2_)
            {
            }
            addr106:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._SchoolBook_HGroup1_c(),this._SchoolBook_Group1_c()];
         if(_loc2_)
         {
         }
         §§goto(addr98);
      }
      
      private function _SchoolBook_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.height = 50;
                  if(_loc2_)
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc3_)
                     {
                     }
                     addr80:
                     _loc1_.document = this;
                  }
                  §§goto(addr83);
               }
            }
         }
         _loc1_.mxmlContent = [this._SchoolBook_LocaLabel1_i()];
         if(!(_loc3_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr80);
               }
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _SchoolBook_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 90;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "flavorText";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_)
                  {
                     _loc1_.id = "flavorText";
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr100);
                  }
               }
               §§goto(addr94);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr94);
            }
         }
         this.flavorText = _loc1_;
         if(_loc3_)
         {
            addr94:
            BindingManager.executeBindings(this,"flavorText",this.flavorText);
            §§goto(addr100);
         }
         addr100:
         return _loc1_;
      }
      
      private function _SchoolBook_Group1_c() : Group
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
               if(_loc2_)
               {
               }
               §§goto(addr66);
            }
            _loc1_.mxmlContent = [this._SchoolBook_SchoolBookEducationContentRight1_i(),this._SchoolBook_SchoolBookEducationFinishedContentRight1_i(),this._SchoolBook_SchoolBookNotAssignableContentRight1_i(),this._SchoolBook_SchoolBookContentLeft1_i()];
            if(_loc2_)
            {
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr66);
            }
         }
         addr66:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SchoolBook_SchoolBookEducationContentRight1_i() : SchoolBookEducationContentRight
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SchoolBookEducationContentRight = new SchoolBookEducationContentRight();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.right = -16;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr88:
               this.contentRight = _loc1_;
               if(!_loc3_)
               {
                  addr93:
                  BindingManager.executeBindings(this,"contentRight",this.contentRight);
               }
            }
            §§goto(addr99);
         }
         _loc1_.id = "contentRight";
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr93);
               }
            }
            §§goto(addr88);
         }
         addr99:
         return _loc1_;
      }
      
      private function _SchoolBook_SchoolBookEducationFinishedContentRight1_i() : SchoolBookEducationFinishedContentRight
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SchoolBookEducationFinishedContentRight = new SchoolBookEducationFinishedContentRight();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.right = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.top = 5;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     §§goto(addr119);
                  }
               }
               _loc1_.visible = false;
               if(!_loc3_)
               {
                  _loc1_.id = "contentRightEducationFinished";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr119);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr119);
               }
               §§goto(addr103);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               addr103:
               this.contentRightEducationFinished = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr119);
         }
         BindingManager.executeBindings(this,"contentRightEducationFinished",this.contentRightEducationFinished);
         addr119:
         return _loc1_;
      }
      
      private function _SchoolBook_SchoolBookNotAssignableContentRight1_i() : SchoolBookNotAssignableContentRight
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SchoolBookNotAssignableContentRight = new SchoolBookNotAssignableContentRight();
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.width = 380;
               if(_loc3_)
               {
                  _loc1_.right = -8;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.top = 5;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  addr82:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr94:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.contentRightFinishedNoDepartment = _loc1_;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr115);
            }
            BindingManager.executeBindings(this,"contentRightFinishedNoDepartment",this.contentRightFinishedNoDepartment);
            §§goto(addr115);
         }
         _loc1_.includeInLayout = false;
         if(!_loc2_)
         {
            _loc1_.visible = false;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.id = "contentRightFinishedNoDepartment";
               if(!_loc2_)
               {
                  §§goto(addr82);
               }
               §§goto(addr94);
            }
         }
         addr115:
         return _loc1_;
      }
      
      private function _SchoolBook_SchoolBookContentLeft1_i() : SchoolBookContentLeft
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SchoolBookContentLeft = new SchoolBookContentLeft();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 380;
            if(_loc3_)
            {
            }
            addr83:
            BindingManager.executeBindings(this,"contentLeft",this.contentLeft);
            §§goto(addr89);
         }
         _loc1_.height = 330;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.left = -6;
            if(_loc2_)
            {
               _loc1_.id = "contentLeft";
               if(_loc3_)
               {
               }
               addr78:
               this.contentLeft = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr89);
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               addr89:
               return _loc1_;
            }
            §§goto(addr78);
         }
         §§goto(addr83);
      }
      
      private function _SchoolBook_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.dynaMCSourceName = "stickytape_left";
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && _loc3_))
         {
            addr64:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr69);
               }
            }
            §§goto(addr69);
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      public function ___SchoolBook_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get contentLeft() : SchoolBookContentLeft
      {
         return this._389389280contentLeft;
      }
      
      public function set contentLeft(param1:SchoolBookContentLeft) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._389389280contentLeft;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this._389389280contentLeft = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentLeft",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentRight() : SchoolBookEducationContentRight
      {
         return this._819495203contentRight;
      }
      
      public function set contentRight(param1:SchoolBookEducationContentRight) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._819495203contentRight;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._819495203contentRight = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentRight",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get contentRightEducationFinished() : SchoolBookEducationFinishedContentRight
      {
         return this._1396691625contentRightEducationFinished;
      }
      
      public function set contentRightEducationFinished(param1:SchoolBookEducationFinishedContentRight) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1396691625contentRightEducationFinished;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1396691625contentRightEducationFinished = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentRightEducationFinished",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get contentRightFinishedNoDepartment() : SchoolBookNotAssignableContentRight
      {
         return this._217608008contentRightFinishedNoDepartment;
      }
      
      public function set contentRightFinishedNoDepartment(param1:SchoolBookNotAssignableContentRight) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._217608008contentRightFinishedNoDepartment;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._217608008contentRightFinishedNoDepartment = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentRightFinishedNoDepartment",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684755691flavorText;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1684755691flavorText = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
               }
            }
         }
         addr68:
      }
   }
}

