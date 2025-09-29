package net.bigpoint.cityrama.view.schoolBook
{
   import flash.events.Event;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FormulaProxy;
   import net.bigpoint.cityrama.model.departmentBook.DepartmentTabProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalListInfoVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.schoolBook.SchoolBookProxy;
   import net.bigpoint.cityrama.view.departmentBook.EmergencyDepartmentBookMediator;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.AddSkillpointEvent;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.EmergencyDepartmentBook;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.schoolBook.ui.components.SchoolBook;
   import net.bigpoint.cityrama.view.schoolBook.ui.events.SchoolBookEvent;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SchoolBookMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "SchoolBookMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "SchoolBookMediator";
      }
      
      private var _academyObject:AcademyFieldObject;
      
      private var _objectSpool:Dictionary;
      
      private var _schoolBookProxy:SchoolBookProxy;
      
      private var _waitingForPhaseUpdate:Boolean = false;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      private var _formulaProxy:FormulaProxy;
      
      private var _intervalId:uint;
      
      private var _intervalRunning:Boolean;
      
      public function SchoolBookMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            super(param1,param2);
            if(!_loc4_)
            {
               this._schoolBookProxy = facade.retrieveProxy(SchoolBookProxy.NAME) as SchoolBookProxy;
            }
         }
      }
      
      override public function getMediatorName() : String
      {
         return SchoolBookMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.PROFESSIONALS_CHANGED,ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.EDUCATIONPOINTS_CHANGED,ApplicationNotificationConstants.ACADEMY_STATE_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_ || Boolean(_loc2_))
         {
            §§push(ApplicationNotificationConstants.PROFESSIONALS_CHANGED);
            if(!_loc4_)
            {
               §§push(_loc2_);
               if(_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ || Boolean(this)))
                     {
                        addr144:
                        §§push(2);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           addr152:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§push(_loc2_);
                        if(_loc4_ && Boolean(this))
                        {
                        }
                        addr156:
                        if(§§pop() === §§pop())
                        {
                           addr157:
                           §§push(3);
                           if(!_loc4_)
                           {
                              addr160:
                           }
                        }
                        else
                        {
                           §§push(4);
                        }
                     }
                     addr121:
                     §§push(_loc2_);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              §§goto(addr144);
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.ACADEMY_STATE_CHANGED);
                        }
                        §§goto(addr157);
                     }
                     §§goto(addr156);
                  }
                  §§goto(addr165);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§push(1);
                     if(!_loc3_)
                     {
                        §§goto(addr160);
                     }
                  }
                  else
                  {
                     §§goto(addr144);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.EDUCATIONPOINTS_CHANGED);
                  if(!_loc4_)
                  {
                     §§goto(addr121);
                  }
               }
               §§goto(addr165);
            }
            §§goto(addr156);
            §§push(_loc2_);
         }
         §§push(0);
         if(_loc4_)
         {
            §§goto(addr152);
         }
         addr165:
         switch(§§pop())
         {
            case 0:
            case 1:
            case 2:
               if(!this._waitingForPhaseUpdate)
               {
                  if(!_loc4_)
                  {
                     RandomUtilities.addstackCall(this.renew);
                     if(_loc4_ && Boolean(_loc2_))
                     {
                     }
                     break;
                  }
                  addr49:
               }
               break;
            case 3:
               this._waitingForPhaseUpdate = false;
               if(!(_loc4_ && Boolean(this)))
               {
                  RandomUtilities.addstackCall(this.renew);
                  if(_loc3_)
                  {
                     §§goto(addr49);
                  }
                  break;
               }
         }
      }
      
      public function get component() : SchoolBook
      {
         return super.viewComponent as SchoolBook;
      }
      
      public function get academyObject() : AcademyFieldObject
      {
         return this._academyObject;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.onRegister();
            if(_loc2_)
            {
            }
            addr51:
            this.setupListeners();
            §§goto(addr53);
         }
         this._objectSpool = new Dictionary();
         if(!_loc1_)
         {
            sendNotification(ApplicationNotificationConstants.HUD_SWITCH_RESCOURCE,ServerResConst.RESOURCE_EDUCATIONPOINTS);
            if(_loc1_ && Boolean(this))
            {
            }
            addr53:
            return;
         }
         §§goto(addr51);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            RandomUtilities.removestackCall(this.renew);
            if(_loc1_)
            {
            }
            §§goto(addr45);
         }
         sendNotification(VirtualTaskNotificationInterest.ACADEMY_LAYER_CLOSED);
         if(_loc1_)
         {
            super.onRemove();
            if(_loc1_ || _loc1_)
            {
               this.removeListeners();
            }
         }
         addr45:
      }
      
      private function renew() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PlayfieldObjectsProxy = null;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.academyObject)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr51:
            }
            else
            {
               _loc1_ = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
               if(!(_loc3_ && _loc3_))
               {
                  this.setData(_loc1_.getAcademyList()[0]);
               }
            }
            return;
         }
         this.setData(this.academyObject);
         §§goto(addr51);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._waitingForPhaseUpdate = false;
            if(!_loc3_)
            {
               this._academyObject = param1 as AcademyFieldObject;
               if(_loc3_)
               {
               }
               §§goto(addr48);
            }
         }
         this.component.data = this._schoolBookProxy.getSchoolBookVo(this._academyObject);
         if(_loc2_)
         {
            this.setTimerCost();
            if(_loc2_)
            {
               §§goto(addr48);
            }
         }
         addr48:
         this.startTimerCostInterval();
      }
      
      private function setTimerCost() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Object = {};
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.rcStock = this.resourceProxy.realCurrency;
            if(!_loc3_)
            {
               _loc1_.cost = 1;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr73);
            }
            §§goto(addr69);
         }
         _loc1_.cost = this.formulaProxy.getInstantFinishCostForAcademyPhase(this._academyObject.academyFieldObjectVo);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr69:
            this.component.instantFinishData = _loc1_;
            §§goto(addr73);
         }
         addr73:
      }
      
      private function get resourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._resourceProxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc1_)
                  {
                     this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                  }
               }
            }
            §§goto(addr46);
         }
         addr46:
         this._resourceProxy;
         return §§pop();
      }
      
      private function get formulaProxy() : FormulaProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._formulaProxy);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr48:
               §§push(this._formulaProxy);
            }
            return §§pop();
         }
         this._formulaProxy = facade.retrieveProxy(FormulaProxy.NAME) as FormulaProxy;
         §§goto(addr48);
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(this.component);
                  if(_loc1_)
                  {
                  }
                  addr54:
                  §§push(SchoolBookEvent.SCHOOL_START_EDUCATION);
                  if(_loc2_ || _loc2_)
                  {
                     §§pop().removeEventListener(§§pop(),this.handleStartEducation);
                     if(!_loc1_)
                     {
                        §§push(this.component);
                        if(_loc2_ || _loc1_)
                        {
                           §§push(SchoolBookEvent.SCHOOL_USE_DEXTRO);
                           if(_loc2_ || _loc1_)
                           {
                              §§pop().removeEventListener(§§pop(),this.handleDextroOnStatPoints);
                              if(_loc2_)
                              {
                              }
                              addr139:
                              §§push(this.component);
                              if(!_loc1_)
                              {
                                 §§push(SchoolBookEvent.HIRE_PROFESSIONAL_TO_DEPARTMENT);
                                 if(_loc2_)
                                 {
                                    addr147:
                                    §§pop().removeEventListener(§§pop(),this.handleHireProfessional);
                                    if(_loc2_ || Boolean(this))
                                    {
                                       §§push(this.component);
                                       if(!_loc1_)
                                       {
                                          addr161:
                                          §§push(SchoolBookEvent.FIRE_PROFESSIONAL);
                                          if(_loc2_ || Boolean(this))
                                          {
                                          }
                                       }
                                    }
                                 }
                                 §§goto(addr195);
                              }
                              addr179:
                              §§push(SchoolBookEvent.SHOW_BUILDING_INFO);
                              if(_loc2_ || _loc2_)
                              {
                                 §§goto(addr195);
                              }
                           }
                           §§goto(addr209);
                        }
                        addr95:
                        §§push(SchoolBookEvent.SCHOOL_BUY_DEXTRO);
                        if(!_loc1_)
                        {
                           §§pop().removeEventListener(§§pop(),this.handleDextroBuy);
                           if(_loc2_ || _loc2_)
                           {
                           }
                           addr175:
                           §§push(this.component);
                           if(_loc2_)
                           {
                              §§goto(addr179);
                           }
                           addr207:
                           addr209:
                           §§pop().removeEventListener(§§pop(),this.handleInstantEducation);
                           addr195:
                           §§pop().removeEventListener(§§pop(),this.handleShowBuildingInfo);
                           if(_loc1_ && _loc2_)
                           {
                           }
                           return;
                           §§push(SchoolBookEvent.SCHOOL_BOOST_EDUCATION);
                        }
                        §§goto(addr195);
                     }
                     §§goto(addr207);
                     §§push(this.component);
                  }
                  §§pop().removeEventListener(§§pop(),this.handleFireProfessional);
                  if(!_loc1_)
                  {
                     §§goto(addr175);
                  }
                  §§goto(addr195);
               }
               §§push(this.component);
               if(_loc2_)
               {
                  §§goto(addr95);
               }
               §§goto(addr179);
            }
            §§push(SchoolBookEvent.SCHOOL_BUY_POINTS);
            if(_loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.handleBuyStatPoints);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                     §§goto(addr54);
                  }
                  §§goto(addr161);
               }
               §§goto(addr195);
            }
            addr129:
            §§pop().removeEventListener(§§pop(),this.handleUseStatPoint);
            if(_loc2_ || _loc1_)
            {
               §§goto(addr139);
            }
            §§goto(addr175);
         }
         §§push(this.component);
         if(_loc2_ || Boolean(this))
         {
            §§push(SchoolBookEvent.SCHOOL_USE_STAT_POINT);
            if(_loc2_)
            {
               §§goto(addr129);
            }
            §§goto(addr147);
         }
         §§goto(addr161);
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(!_loc2_)
               {
                  §§push(this.component);
                  if(_loc1_)
                  {
                  }
                  addr137:
                  §§push(SchoolBookEvent.HIRE_PROFESSIONAL_TO_DEPARTMENT);
                  if(_loc1_ || Boolean(this))
                  {
                     §§pop().addEventListener(§§pop(),this.handleHireProfessional);
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr201);
                  }
                  addr164:
                  §§pop().addEventListener(§§pop(),this.handleFireProfessional);
                  if(!_loc2_)
                  {
                     addr169:
                     §§push(this.component);
                     if(_loc1_)
                     {
                        §§push(SchoolBookEvent.SHOW_BUILDING_INFO);
                        if(!_loc2_)
                        {
                           addr184:
                           §§pop().addEventListener(§§pop(),this.handleShowBuildingInfo);
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           §§goto(addr201);
                        }
                        §§goto(addr198);
                     }
                     addr196:
                     addr198:
                     §§pop().addEventListener(§§pop(),this.handleInstantEducation);
                     addr201:
                     return;
                     §§push(SchoolBookEvent.SCHOOL_BOOST_EDUCATION);
                  }
                  §§goto(addr196);
                  §§push(this.component);
               }
               §§push(this.component);
               if(_loc1_)
               {
                  addr160:
                  §§push(SchoolBookEvent.FIRE_PROFESSIONAL);
                  if(!_loc2_)
                  {
                     §§goto(addr164);
                  }
                  §§goto(addr198);
               }
               §§goto(addr196);
            }
            §§push(SchoolBookEvent.SCHOOL_BUY_POINTS);
            if(!_loc2_)
            {
               §§pop().addEventListener(§§pop(),this.handleBuyStatPoints);
               if(_loc1_ || _loc2_)
               {
               }
               addr85:
               §§push(this.component);
               if(_loc1_ || Boolean(this))
               {
                  §§push(SchoolBookEvent.SCHOOL_BUY_DEXTRO);
                  if(!_loc2_)
                  {
                     §§pop().addEventListener(§§pop(),this.handleDextroBuy);
                     if(_loc1_)
                     {
                        §§push(this.component);
                        if(!_loc2_)
                        {
                           §§push(AddSkillpointEvent.ADD);
                           if(_loc1_ || _loc2_)
                           {
                              addr123:
                              §§pop().addEventListener(§§pop(),this.handleUseStatPoint);
                              if(_loc1_ || _loc1_)
                              {
                                 §§push(this.component);
                                 if(_loc2_)
                                 {
                                 }
                                 §§goto(addr160);
                              }
                              §§goto(addr169);
                           }
                        }
                     }
                     §§goto(addr164);
                  }
                  §§goto(addr184);
               }
               §§goto(addr137);
            }
            §§goto(addr198);
         }
         §§push(this.component);
         if(!(_loc2_ && _loc2_))
         {
            §§push(SchoolBookEvent.SCHOOL_START_EDUCATION);
            if(!(_loc2_ && Boolean(this)))
            {
               §§pop().addEventListener(§§pop(),this.handleStartEducation);
               if(_loc1_ || _loc2_)
               {
                  §§push(this.component);
                  if(_loc1_)
                  {
                  }
                  §§goto(addr160);
               }
               §§goto(addr169);
            }
            §§goto(addr184);
         }
         §§push(SchoolBookEvent.SCHOOL_USE_DEXTRO);
         if(!_loc2_)
         {
            §§pop().addEventListener(§§pop(),this.handleDextroOnStatPoints);
            if(!_loc2_)
            {
               §§goto(addr85);
            }
            §§goto(addr169);
         }
         §§goto(addr123);
      }
      
      private function handleDextroBuy(param1:SchoolBookEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.clearSpool();
            if(_loc2_ && Boolean(param1))
            {
            }
            §§goto(addr45);
         }
         facade.sendNotification(ApplicationNotificationConstants.OPEN_GOOD_PURCHASE,{"cat":ServerTagConstants.GOOD_DEXTRO});
         addr45:
      }
      
      private function handleShowBuildingInfo(param1:SchoolBookEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:PopupSettingsVo = null;
         var _loc3_:Object = null;
         if(_loc5_)
         {
            if(!param1.infrastructureFieldObject)
            {
            }
            §§goto(addr128);
         }
         _loc2_ = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(!(_loc4_ && Boolean(param1)))
         {
            _loc2_.modal = true;
            if(_loc5_ || Boolean(_loc3_))
            {
               _loc2_.viewClass = EmergencyDepartmentBook;
               if(_loc5_ || Boolean(_loc2_))
               {
               }
               addr75:
               _loc2_.mediatorName = EmergencyDepartmentBookMediator.NAME;
            }
            _loc2_.mediatorClass = EmergencyDepartmentBookMediator;
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr75);
            }
         }
         _loc3_ = new Object();
         if(!_loc4_)
         {
            _loc3_.index = DepartmentTabProxy.DEPARTMENT_INDEX;
            if(_loc5_ || Boolean(this))
            {
               _loc3_.cat = param1.infrastructureFieldObject.emergencyFieldObjectVo.department[0];
               if(_loc5_)
               {
                  _loc2_.data = _loc3_;
                  if(_loc5_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr128);
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc2_);
         addr128:
      }
      
      private function handleFireProfessional(param1:SchoolBookEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ProfessionalListInfoVo = EmergencyLayerProxy.getPLIVOfromPDTO(param1.pDTO);
         if(_loc4_ || Boolean(this))
         {
            facade.sendNotification(MiniLayerConstants.OPEN_MINI_PROFESSIONAL_FIRE,_loc2_.profId);
         }
      }
      
      private function handleHireProfessional(param1:SchoolBookEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = {};
         if(_loc4_)
         {
            _loc2_.did = param1.bid;
            if(_loc4_ || _loc3_)
            {
               _loc2_.bid = this._academyObject.billboardObjectVo.buildingDTO.id;
               if(_loc4_)
               {
                  _loc2_.prof = this._academyObject.billboardObjectVo.buildingDTO.professionals[0].id;
                  if(_loc3_)
                  {
                  }
               }
            }
            facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_HIRE_PROFESSIONAL,_loc2_);
         }
      }
      
      private function handleBuyStatPoints(param1:SchoolBookEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            this.clearSpool();
         }
         var _loc2_:Object = {};
         if(_loc3_ || Boolean(this))
         {
            _loc2_.pfi = this._academyObject.billboardObjectVo.buildingDTO.id;
            if(_loc4_)
            {
            }
            §§goto(addr64);
         }
         _loc2_.cbi = this._academyObject.academyFieldObjectVo.educationPhase.configPhaseId;
         if(_loc3_)
         {
            addr64:
            _loc2_.rc = false;
            if(!_loc4_)
            {
               addr69:
               facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_ADD_EDUCATION_STEP,_loc2_);
            }
            return;
         }
         §§goto(addr69);
      }
      
      private function handleStartEducation(param1:SchoolBookEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = false;
         var _loc3_:Object = null;
         if(!_loc4_)
         {
            §§push(this.component.contentLeft.unassignedSkillPoints);
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(!§§pop());
               if(!_loc4_)
               {
                  _loc2_ = §§pop();
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(_loc2_);
                  }
               }
            }
            if(!§§pop())
            {
               if(_loc5_ || Boolean(param1))
               {
                  sendNotification(MiniLayerConstants.OPEN_MINI_PROFESSIONAL_UNSPENT_SKILLPOINTS_MINI_LAYER);
                  if(_loc5_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr123);
            }
            else
            {
               _loc3_ = {};
               if(!(_loc4_ && Boolean(this)))
               {
                  _loc3_.pfi = this._academyObject.billboardObjectVo.buildingDTO.id;
                  if(_loc5_ || Boolean(this))
                  {
                     _loc3_.bst = false;
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_START_EDUCATION,_loc3_);
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.startTimerCostInterval();
            }
            §§goto(addr121);
         }
         addr121:
         this.clearSpool();
         addr123:
      }
      
      private function handleInstantEducation(param1:SchoolBookEvent) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:* = false;
         var _loc3_:Object = null;
         var _loc4_:* = NaN;
         var _loc5_:PlayerResourceProxy = null;
         if(_loc7_)
         {
            §§push(this.component.contentLeft.unassignedSkillPoints);
            if(_loc7_ || Boolean(param1))
            {
               §§push(!§§pop());
               if(_loc7_ || Boolean(_loc3_))
               {
                  _loc2_ = §§pop();
                  if(_loc7_ || Boolean(this))
                  {
                  }
                  addr208:
                  this.clearSpool();
                  addr210:
                  return;
                  addr68:
               }
            }
            addr54:
            if(!§§pop())
            {
               if(!(_loc6_ && _loc2_))
               {
                  sendNotification(MiniLayerConstants.OPEN_MINI_PROFESSIONAL_UNSPENT_SKILLPOINTS_MINI_LAYER);
                  if(_loc6_)
                  {
                  }
                  §§goto(addr210);
               }
               §§goto(addr68);
            }
            else
            {
               _loc3_ = {};
               if(!_loc6_)
               {
                  §§push(this.formulaProxy.getInstantFinishCostForAcademyPhase(this._academyObject.academyFieldObjectVo));
                  if(!_loc6_)
                  {
                     §§push(§§pop());
                  }
                  _loc4_ = §§pop();
               }
               _loc5_ = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
               if(_loc5_.realCurrency < _loc4_)
               {
                  if(!_loc6_)
                  {
                     sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        return;
                     }
                     addr203:
                     facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_BOOSTPHASE,_loc3_);
                  }
               }
               else if(!param1.educationRunning)
               {
                  if(_loc7_)
                  {
                     _loc3_.pfi = this._academyObject.billboardObjectVo.buildingDTO.id;
                     if(_loc6_ && Boolean(this))
                     {
                     }
                     §§goto(addr203);
                  }
                  _loc3_.bst = true;
                  if(_loc7_ || Boolean(this))
                  {
                     facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_START_EDUCATION,_loc3_);
                     if(!(_loc7_ || Boolean(_loc3_)))
                     {
                        addr189:
                        _loc3_.phaseId = this._academyObject.academyFieldObjectVo.educationPhase.phaseId;
                        if(_loc6_ && Boolean(_loc3_))
                        {
                        }
                     }
                  }
                  §§goto(addr203);
               }
               else
               {
                  _loc3_.buildingId = this._academyObject.billboardObjectVo.buildingDTO.id;
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     §§goto(addr189);
                  }
               }
            }
            §§goto(addr208);
         }
         §§goto(addr54);
         §§push(_loc2_);
      }
      
      private function handleDextroOnStatPoints(param1:SchoolBookEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc2_)
         {
            this.clearSpool();
         }
         var _loc2_:Object = {};
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            _loc2_.pfi = this._academyObject.billboardObjectVo.buildingDTO.id;
            if(_loc3_ || Boolean(param1))
            {
               _loc2_.cbi = this._academyObject.academyFieldObjectVo.educationPhase.configPhaseId;
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               §§goto(addr89);
            }
            _loc2_.rc = true;
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr89);
         }
         facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_ADD_EDUCATION_STEP,_loc2_);
         addr89:
      }
      
      private function handleUseStatPoint(param1:AddSkillpointEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1.sendToServerNow)
            {
               if(_loc3_)
               {
                  this.addToSpool(param1);
                  if(_loc2_)
                  {
                  }
               }
            }
            else
            {
               this.addToSpool(param1);
            }
            §§goto(addr41);
         }
         this.clearSpool();
         if(_loc2_)
         {
         }
         addr41:
      }
      
      private function clearSpool() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:Object = null;
         for each(_loc1_ in this._objectSpool)
         {
            if(_loc5_ || Boolean(_loc1_))
            {
               facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_SPEND_SKILLPOINT,_loc1_);
            }
         }
         if(_loc5_)
         {
            this._objectSpool = new Dictionary();
         }
      }
      
      private function addToSpool(param1:AddSkillpointEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            var _loc2_:* = this.component.contentLeft;
            §§push(_loc2_.skillPointsAvailable);
            if(_loc5_)
            {
               §§push(§§pop() - 1);
            }
            var _loc3_:* = §§pop();
            if(_loc5_)
            {
               _loc2_.skillPointsAvailable = _loc3_;
            }
            if(!(_loc4_ && Boolean(param1)))
            {
               if(this._objectSpool[param1.professionalId + param1.attributeType] != null)
               {
                  if(_loc5_ || _loc3_)
                  {
                     _loc2_ = this._objectSpool[param1.professionalId + param1.attributeType];
                     _loc3_ = _loc2_.amount + 1;
                     if(!_loc4_)
                     {
                        _loc2_.amount = _loc3_;
                     }
                     if(_loc4_)
                     {
                     }
                  }
               }
               else
               {
                  this._objectSpool[param1.professionalId + param1.attributeType] = {
                     "profId":param1.professionalId,
                     "attributeType":param1.attributeType,
                     "amount":1
                  };
               }
            }
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.clearSpool();
            if(_loc2_)
            {
               this.clearTimerCostInterval();
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
         }
      }
      
      private function startTimerCostInterval() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._academyObject);
            if(_loc2_ || Boolean(this))
            {
               addr80:
               §§push(§§pop().academyFieldObjectVo);
               if(_loc2_)
               {
                  addr81:
                  §§push(§§pop().educationPhase);
                  if(_loc2_ || _loc1_)
                  {
                     §§push(§§pop().behaviourInitialTime);
                     if(!_loc1_)
                     {
                        addr83:
                        §§push(0);
                        if(!(_loc1_ && _loc1_))
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(!§§pop());
                              if(_loc2_ || _loc1_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc1_)
                                    {
                                    }
                                 }
                                 §§goto(addr94);
                              }
                           }
                           §§pop();
                           if(!_loc1_)
                           {
                              §§push(this._academyObject);
                           }
                        }
                        §§push(§§pop() == §§pop());
                        if(!(_loc1_ && _loc1_))
                        {
                           §§push(!§§pop());
                           if(!_loc1_)
                           {
                              §§goto(addr94);
                           }
                        }
                        §§goto(addr111);
                     }
                     addr82:
                     §§goto(addr83);
                     §§push(0);
                  }
                  §§goto(addr82);
                  §§push(§§pop().behaviourEndTime);
               }
               §§goto(addr81);
               §§push(§§pop().educationPhase);
            }
            §§goto(addr80);
            §§push(§§pop().academyFieldObjectVo);
         }
         this._intervalId = setInterval(this.setTimerCost,1000);
         addr94:
         if(§§pop())
         {
            if(_loc2_ || _loc2_)
            {
               addr111:
               if(!this._intervalRunning)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            this._intervalRunning = true;
            if(_loc2_)
            {
            }
         }
      }
      
      private function clearTimerCostInterval() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(this._intervalRunning)
            {
               if(!_loc1_)
               {
                  clearInterval(this._intervalId);
                  if(_loc1_)
                  {
                  }
               }
            }
            §§goto(addr42);
         }
         this._intervalRunning = false;
         addr42:
      }
   }
}

