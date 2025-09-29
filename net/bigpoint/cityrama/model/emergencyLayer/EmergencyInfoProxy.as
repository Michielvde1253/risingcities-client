package net.bigpoint.cityrama.model.emergencyLayer
{
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerProfessionalConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyInfoVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.SlotProfessionalVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.professionals.ProfessionalProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeThresholdDTO;
   import net.bigpoint.cityrama.model.server.vo.server.DepartmentRequirementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.EmergencyDTO;
   import net.bigpoint.cityrama.model.server.vo.server.EmergencyRequirementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class EmergencyInfoProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "EmergencyInfoProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         NAME = "EmergencyInfoProxy";
      }
      
      private var _configProxy:GameConfigProxy;
      
      private var _securityMatrixProxy:SecurityMatrixProxy;
      
      private var _professionalProxy:ProfessionalProxy;
      
      private var _storageProxy:LocalStorageProxy;
      
      private var _emergencyDictionary:Dictionary;
      
      public function EmergencyInfoProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
            if(_loc1_)
            {
            }
            §§goto(addr69);
         }
         this._securityMatrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
         if(!(_loc2_ && Boolean(this)))
         {
            this._professionalProxy = facade.retrieveProxy(ProfessionalProxy.NAME) as ProfessionalProxy;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr69);
            }
         }
         addr69:
         this._storageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
         if(!(_loc2_ && Boolean(this)))
         {
            this._emergencyDictionary = new Dictionary();
         }
      }
      
      public function getEmergencyInfo(param1:BillboardObjectVo, param2:Boolean = false) : EmergencyInfoVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            if(this._emergencyDictionary[param1.buildingDTO.id])
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            return this.addEmergency(param1);
         }
         return this._emergencyDictionary[param1.buildingDTO.id];
      }
      
      public function removeEmergency(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            delete this._emergencyDictionary[param1];
         }
      }
      
      public function calculateTempAttribute(param1:EmergencyInfoVo, param2:ProfessionalDTO, param3:String) : Number
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         var _loc6_:* = param3;
         if(!(_loc7_ && Boolean(param2)))
         {
            §§push(ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY);
            if(!(_loc7_ && Boolean(param2)))
            {
               §§push(_loc6_);
               if(!_loc7_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc7_)
                     {
                        §§push(0);
                        if(_loc8_ || Boolean(param2))
                        {
                        }
                     }
                     §§goto(addr198);
                  }
                  else
                  {
                     §§push(ServerProfessionalConstants.ATTRIBUTE_LUCK);
                     if(_loc8_)
                     {
                        §§push(_loc6_);
                        if(_loc8_ || Boolean(param2))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc8_ || Boolean(this))
                              {
                              }
                              §§goto(addr198);
                           }
                           else
                           {
                              §§push(ServerProfessionalConstants.ATTRIBUTE_GOOFINESS);
                           }
                        }
                     }
                  }
                  §§goto(addr190);
               }
               §§goto(addr189);
            }
            addr189:
            if(§§pop() === §§pop())
            {
               addr190:
               §§push(2);
               if(_loc8_)
               {
                  addr193:
               }
               §§goto(addr198);
            }
            else
            {
               §§push(3);
            }
            addr198:
            switch(§§pop())
            {
               case 0:
                  §§push(param1.efficiencyPoints);
                  if(_loc8_)
                  {
                     §§push(§§pop());
                     if(!_loc7_)
                     {
                        _loc4_ = §§pop();
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           addr59:
                           §§push(param1.efficiencyMaxPoints);
                           if(!_loc7_)
                           {
                              §§push(§§pop());
                              if(_loc8_ || Boolean(param2))
                              {
                                 _loc5_ = §§pop();
                                 if(_loc8_)
                                 {
                                 }
                              }
                              addr214:
                              §§push(_loc4_);
                              if(_loc8_)
                              {
                                 addr217:
                                 §§push(§§pop() + this._professionalProxy.getAttributePointsByType(param2,param3));
                                 if(_loc8_)
                                 {
                                 }
                                 addr226:
                                 _loc4_ = §§pop();
                                 break;
                              }
                              §§goto(addr226);
                              §§push(§§pop());
                           }
                           _loc4_ = §§pop();
                           if(_loc8_)
                           {
                           }
                           §§goto(addr214);
                        }
                        §§push(param1.luckMaxPoints);
                        if(_loc8_)
                        {
                           §§push(§§pop());
                           if(_loc8_)
                           {
                              _loc5_ = §§pop();
                              if(_loc7_)
                              {
                                 addr121:
                              }
                           }
                           §§goto(addr214);
                        }
                        else
                        {
                           addr83:
                           §§push(§§pop());
                           if(_loc8_ || Boolean(param1))
                           {
                              addr91:
                              _loc4_ = §§pop();
                              if(_loc8_)
                              {
                                 §§push(param1.goofyMaxPoints);
                                 if(_loc7_)
                                 {
                                 }
                                 addr106:
                                 _loc5_ = §§pop();
                                 if(!(_loc7_ && Boolean(param2)))
                                 {
                                    §§goto(addr121);
                                 }
                                 break;
                              }
                              §§goto(addr214);
                           }
                        }
                        §§goto(addr226);
                     }
                     §§push(§§pop());
                     if(_loc8_ || Boolean(param3))
                     {
                        §§goto(addr106);
                     }
                     §§goto(addr217);
                  }
                  addr56:
                  §§push(§§pop());
                  if(!_loc7_)
                  {
                     §§goto(addr59);
                  }
                  §§goto(addr91);
               case 1:
                  §§push(param1.luckPoints);
                  if(_loc8_)
                  {
                     §§goto(addr56);
                  }
                  §§goto(addr106);
               case 2:
                  §§push(param1.goofyPoints);
                  if(_loc8_ || Boolean(param3))
                  {
                     §§goto(addr83);
                  }
                  §§goto(addr214);
               default:
                  §§goto(addr214);
            }
            return Math.round(_loc4_ / (_loc5_ / 100));
            §§push(_loc6_);
         }
         §§push(1);
         if(_loc7_ && Boolean(param1))
         {
            §§goto(addr193);
         }
         §§goto(addr198);
      }
      
      public function calculateTempSuccessRate(param1:EmergencyInfoVo, param2:ProfessionalDTO, param3:int) : Number
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc5_:EmergencyRequirementDTO = null;
         var _loc6_:EmergencyRequirementDTO = null;
         var _loc7_:* = NaN;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc4_:Number = param1.currentSuccessPoints;
         if(_loc13_)
         {
            if(param1.slotVector.length)
            {
               if(_loc13_)
               {
               }
               addr44:
               for each(_loc6_ in param1.emergencyDTO.config.emergencyRequirements)
               {
                  if(_loc6_.slotNumber == param3)
                  {
                     _loc5_ = _loc6_;
                     break;
                  }
               }
               if(_loc13_)
               {
                  §§push(Boolean(_loc5_));
                  if(!(_loc12_ && Boolean(param2)))
                  {
                     if(§§pop())
                     {
                        if(_loc12_ && Boolean(param2))
                        {
                        }
                     }
                     addr96:
                     if(§§pop())
                     {
                        if(_loc13_ || Boolean(param1))
                        {
                           §§push(0);
                           if(_loc13_)
                           {
                              §§push(§§pop());
                              if(_loc13_)
                              {
                                 _loc7_ = §§pop();
                                 if(_loc13_ || Boolean(this))
                                 {
                                    §§push(param2.configSpecialisation.department);
                                    if(_loc13_ || Boolean(param2))
                                    {
                                       addr487:
                                       if(§§pop() == _loc5_.configSpecialization.department)
                                       {
                                          if(!(_loc12_ && Boolean(param3)))
                                          {
                                             §§push(_loc5_.configSpecialization);
                                             if(!(_loc12_ && Boolean(param2)))
                                             {
                                                §§push(§§pop().rank);
                                                if(!(_loc12_ && Boolean(this)))
                                                {
                                                   §§push(param2.configSpecialisation);
                                                   if(!(_loc12_ && Boolean(param3)))
                                                   {
                                                      §§push(§§pop().rank);
                                                      if(_loc13_)
                                                      {
                                                         §§push(§§pop() - §§pop());
                                                         if(_loc13_ || Boolean(param3))
                                                         {
                                                            §§push(0);
                                                            if(_loc13_)
                                                            {
                                                               if(§§pop() <= §§pop())
                                                               {
                                                                  if(!_loc12_)
                                                                  {
                                                                     §§push(_loc5_.configSpecialization);
                                                                     if(_loc13_)
                                                                     {
                                                                        §§push(§§pop().rank);
                                                                        if(!_loc12_)
                                                                        {
                                                                           §§push(param2.configSpecialisation);
                                                                           if(_loc13_ || Boolean(this))
                                                                           {
                                                                              §§push(§§pop().rank);
                                                                              if(_loc13_)
                                                                              {
                                                                                 if(§§pop() == §§pop())
                                                                                 {
                                                                                    if(_loc13_)
                                                                                    {
                                                                                    }
                                                                                    addr387:
                                                                                    §§push(_loc5_.configSpecialization);
                                                                                    if(_loc12_)
                                                                                    {
                                                                                    }
                                                                                    addr496:
                                                                                    _loc9_ = §§pop();
                                                                                    if(_loc13_ || Boolean(param2))
                                                                                    {
                                                                                       §§push(_loc5_.configSpecialization);
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(_loc5_.configSpecialization);
                                                                                    if(_loc13_)
                                                                                    {
                                                                                       addr287:
                                                                                       §§push(§§pop().rank);
                                                                                       if(!_loc12_)
                                                                                       {
                                                                                          §§push(param2.configSpecialisation);
                                                                                          if(_loc13_)
                                                                                          {
                                                                                             addr711:
                                                                                             §§push(§§pop().rank);
                                                                                             if(!(_loc12_ && Boolean(param1)))
                                                                                             {
                                                                                                addr338:
                                                                                                if(§§pop() < §§pop())
                                                                                                {
                                                                                                   if(!(_loc12_ && Boolean(param3)))
                                                                                                   {
                                                                                                      §§push(_loc5_.configSpecialization);
                                                                                                      if(_loc13_ || Boolean(this))
                                                                                                      {
                                                                                                         §§push(§§pop().slotMaxValue);
                                                                                                         if(!(_loc12_ && Boolean(this)))
                                                                                                         {
                                                                                                            §§push(§§pop());
                                                                                                            if(_loc13_)
                                                                                                            {
                                                                                                               _loc7_ = §§pop();
                                                                                                               if(_loc12_ && Boolean(param1))
                                                                                                               {
                                                                                                               }
                                                                                                            }
                                                                                                            addr736:
                                                                                                            _loc7_ = §§pop();
                                                                                                            if(_loc12_)
                                                                                                            {
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      else
                                                                                                      {
                                                                                                         addr467:
                                                                                                         §§push(§§pop().rank);
                                                                                                         if(!(_loc12_ && Boolean(this)))
                                                                                                         {
                                                                                                            §§push(param2.configSpecialisation);
                                                                                                         }
                                                                                                         §§push(§§pop() * 0.25);
                                                                                                         if(!_loc12_)
                                                                                                         {
                                                                                                            §§push(§§pop());
                                                                                                            if(_loc13_ || Boolean(param1))
                                                                                                            {
                                                                                                               _loc7_ = §§pop();
                                                                                                               if(_loc12_ && Boolean(param2))
                                                                                                               {
                                                                                                               }
                                                                                                            }
                                                                                                            addr774:
                                                                                                            §§push(§§pop());
                                                                                                            if(_loc13_)
                                                                                                            {
                                                                                                               _loc7_ = §§pop();
                                                                                                               if(_loc12_)
                                                                                                               {
                                                                                                               }
                                                                                                            }
                                                                                                            else
                                                                                                            {
                                                                                                               addr792:
                                                                                                               if(§§pop() == 2)
                                                                                                               {
                                                                                                                  if(_loc13_)
                                                                                                                  {
                                                                                                                     §§push(_loc7_);
                                                                                                                     if(_loc13_ || Boolean(param1))
                                                                                                                     {
                                                                                                                        addr803:
                                                                                                                        §§push(0.25);
                                                                                                                        if(!(_loc12_ && Boolean(param1)))
                                                                                                                        {
                                                                                                                           addr811:
                                                                                                                           §§push(§§pop() * §§pop());
                                                                                                                           if(_loc12_ && Boolean(param3))
                                                                                                                           {
                                                                                                                           }
                                                                                                                           addr855:
                                                                                                                           _loc4_ = §§pop();
                                                                                                                           addr854:
                                                                                                                        }
                                                                                                                        §§push(§§pop() + §§pop());
                                                                                                                        if(_loc13_ || Boolean(param2))
                                                                                                                        {
                                                                                                                           §§goto(addr854);
                                                                                                                        }
                                                                                                                        §§goto(addr855);
                                                                                                                     }
                                                                                                                     addr819:
                                                                                                                     §§push(§§pop());
                                                                                                                     if(_loc13_ || Boolean(param3))
                                                                                                                     {
                                                                                                                        addr827:
                                                                                                                        _loc7_ = §§pop();
                                                                                                                        if(_loc13_)
                                                                                                                        {
                                                                                                                        }
                                                                                                                     }
                                                                                                                  }
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      addr733:
                                                                                                      §§push(§§pop());
                                                                                                      if(!_loc12_)
                                                                                                      {
                                                                                                         §§goto(addr736);
                                                                                                      }
                                                                                                      §§goto(addr855);
                                                                                                   }
                                                                                                   addr600:
                                                                                                   §§push(param1.requiredHospitalGrade);
                                                                                                   if(_loc12_)
                                                                                                   {
                                                                                                   }
                                                                                                   addr782:
                                                                                                   §§push(_loc8_);
                                                                                                }
                                                                                             }
                                                                                             §§push(§§pop() - §§pop());
                                                                                             if(_loc13_ || Boolean(param1))
                                                                                             {
                                                                                                §§push(0);
                                                                                                if(!_loc12_)
                                                                                                {
                                                                                                   if(§§pop() <= §§pop())
                                                                                                   {
                                                                                                      if(!_loc12_)
                                                                                                      {
                                                                                                         addr725:
                                                                                                         §§push(_loc7_);
                                                                                                         if(!(_loc12_ && Boolean(param3)))
                                                                                                         {
                                                                                                            §§goto(addr733);
                                                                                                         }
                                                                                                         else
                                                                                                         {
                                                                                                            §§goto(addr774);
                                                                                                         }
                                                                                                      }
                                                                                                   }
                                                                                                   else
                                                                                                   {
                                                                                                      §§push(_loc9_);
                                                                                                      if(!(_loc12_ && Boolean(param1)))
                                                                                                      {
                                                                                                         addr748:
                                                                                                         §§push(_loc8_);
                                                                                                         if(_loc13_)
                                                                                                         {
                                                                                                         }
                                                                                                      }
                                                                                                      §§goto(addr782);
                                                                                                   }
                                                                                                   §§goto(addr855);
                                                                                                }
                                                                                                addr757:
                                                                                                if(§§pop() == §§pop())
                                                                                                {
                                                                                                   if(_loc13_)
                                                                                                   {
                                                                                                      §§push(_loc7_);
                                                                                                      if(_loc13_ || Boolean(param3))
                                                                                                      {
                                                                                                         addr768:
                                                                                                         §§push(0.5);
                                                                                                         if(_loc13_)
                                                                                                         {
                                                                                                            §§push(§§pop() * §§pop());
                                                                                                            if(!_loc12_)
                                                                                                            {
                                                                                                               §§goto(addr774);
                                                                                                            }
                                                                                                            §§goto(addr827);
                                                                                                         }
                                                                                                         §§goto(addr811);
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   §§goto(addr782);
                                                                                                   §§push(_loc9_);
                                                                                                }
                                                                                                §§goto(addr811);
                                                                                             }
                                                                                             §§goto(addr803);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             addr365:
                                                                                             §§push(§§pop().rank);
                                                                                             if(_loc12_)
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                          §§push(§§pop() - §§pop());
                                                                                          if(_loc13_)
                                                                                          {
                                                                                             §§push(1);
                                                                                             if(_loc13_)
                                                                                             {
                                                                                                §§goto(addr757);
                                                                                             }
                                                                                             §§goto(addr792);
                                                                                          }
                                                                                          §§goto(addr774);
                                                                                       }
                                                                                       addr604:
                                                                                       §§push(§§pop());
                                                                                       if(_loc13_ || Boolean(this))
                                                                                       {
                                                                                          _loc9_ = §§pop();
                                                                                          if(_loc13_ || Boolean(this))
                                                                                          {
                                                                                             addr620:
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr782);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              addr783:
                                                                              §§push(§§pop() - §§pop());
                                                                              if(_loc13_ || Boolean(param2))
                                                                              {
                                                                                 §§goto(addr792);
                                                                              }
                                                                              §§goto(addr811);
                                                                           }
                                                                        }
                                                                        addr703:
                                                                        §§push(_loc8_);
                                                                        if(_loc13_ || Boolean(param3))
                                                                        {
                                                                           §§goto(addr711);
                                                                        }
                                                                        §§goto(addr783);
                                                                     }
                                                                     addr464:
                                                                     §§push(§§pop().slotMaxValue);
                                                                     if(!_loc12_)
                                                                     {
                                                                        §§goto(addr467);
                                                                     }
                                                                     §§goto(addr496);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(_loc5_.configSpecialization);
                                                                  if(_loc13_ || Boolean(this))
                                                                  {
                                                                     §§push(§§pop().rank);
                                                                     if(!(_loc12_ && Boolean(param3)))
                                                                     {
                                                                        §§push(param2.configSpecialisation);
                                                                        if(!(_loc12_ && Boolean(param3)))
                                                                        {
                                                                           §§goto(addr365);
                                                                        }
                                                                     }
                                                                     addr530:
                                                                     §§push(§§pop());
                                                                     if(!(_loc12_ && Boolean(param3)))
                                                                     {
                                                                        _loc9_ = §§pop();
                                                                        if(_loc12_ && Boolean(param2))
                                                                        {
                                                                        }
                                                                     }
                                                                     §§goto(addr620);
                                                                  }
                                                               }
                                                               addr692:
                                                               §§push(§§pop().slotMaxValue);
                                                               if(!(_loc12_ && Boolean(param1)))
                                                               {
                                                                  §§push(0.5);
                                                                  if(_loc13_)
                                                                  {
                                                                     §§push(§§pop() * §§pop());
                                                                     if(!_loc12_)
                                                                     {
                                                                        addr405:
                                                                        §§push(§§pop());
                                                                        if(_loc13_)
                                                                        {
                                                                           _loc7_ = §§pop();
                                                                           if(!_loc12_)
                                                                           {
                                                                              addr411:
                                                                           }
                                                                           §§goto(addr725);
                                                                        }
                                                                        §§goto(addr736);
                                                                     }
                                                                     §§goto(addr768);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr467);
                                                                  }
                                                               }
                                                               while(true)
                                                               {
                                                                  switch(§§pop())
                                                                  {
                                                                     case 0:
                                                                        §§push(param1.currentFireGrade);
                                                                        if(_loc13_)
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(!(_loc12_ && Boolean(param2)))
                                                                           {
                                                                              addr518:
                                                                              _loc8_ = §§pop();
                                                                              if(_loc13_)
                                                                              {
                                                                                 §§push(param1.requiredFireGrade);
                                                                                 if(_loc12_ && Boolean(this))
                                                                                 {
                                                                                    addr557:
                                                                                    §§push(§§pop());
                                                                                    if(!_loc12_)
                                                                                    {
                                                                                       _loc8_ = §§pop();
                                                                                       if(!(_loc12_ && Boolean(param3)))
                                                                                       {
                                                                                          addr568:
                                                                                          §§push(param1.requiredPoliceGrade);
                                                                                          if(_loc12_)
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr782);
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr703);
                                                                                 }
                                                                                 §§goto(addr783);
                                                                              }
                                                                              §§goto(addr600);
                                                                           }
                                                                           §§goto(addr530);
                                                                        }
                                                                        §§goto(addr604);
                                                                     case 1:
                                                                        §§push(param1.currentPoliceGrade);
                                                                        if(_loc13_ || Boolean(this))
                                                                        {
                                                                           §§goto(addr557);
                                                                        }
                                                                        §§goto(addr600);
                                                                     case 2:
                                                                        §§push(param1.currentHospitalGrade);
                                                                        if(!_loc12_)
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(!_loc13_)
                                                                           {
                                                                              continue;
                                                                           }
                                                                        }
                                                                        §§goto(addr748);
                                                                  }
                                                               }
                                                               addr692:
                                                            }
                                                            addr379:
                                                            if(§§pop() == §§pop())
                                                            {
                                                               if(!(_loc12_ && Boolean(param2)))
                                                               {
                                                                  §§goto(addr387);
                                                               }
                                                               else
                                                               {
                                                                  addr455:
                                                                  §§push(_loc5_.configSpecialization);
                                                                  if(_loc13_ || Boolean(param3))
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(_loc5_.configSpecialization);
                                                               if(_loc13_ || Boolean(param2))
                                                               {
                                                                  §§goto(addr467);
                                                               }
                                                            }
                                                            §§goto(addr464);
                                                         }
                                                         addr252:
                                                         §§push(§§pop());
                                                         if(!_loc12_)
                                                         {
                                                            _loc7_ = §§pop();
                                                            if(!_loc12_)
                                                            {
                                                               addr282:
                                                            }
                                                            §§goto(addr338);
                                                         }
                                                         §§goto(addr819);
                                                      }
                                                      §§push(§§pop() - §§pop());
                                                      if(!_loc12_)
                                                      {
                                                         §§push(1);
                                                         if(_loc13_ || Boolean(this))
                                                         {
                                                            §§goto(addr379);
                                                         }
                                                         §§goto(addr757);
                                                      }
                                                      §§goto(addr405);
                                                   }
                                                   §§push(§§pop().rank);
                                                   if(!_loc12_)
                                                   {
                                                      §§push(§§pop() - §§pop());
                                                      if(_loc13_ || Boolean(param3))
                                                      {
                                                         addr449:
                                                         §§push(2);
                                                         if(_loc13_)
                                                         {
                                                            if(§§pop() == §§pop())
                                                            {
                                                               if(_loc13_)
                                                               {
                                                                  §§goto(addr455);
                                                               }
                                                               addr588:
                                                            }
                                                         }
                                                         §§goto(addr792);
                                                      }
                                                      §§goto(addr819);
                                                   }
                                                   §§goto(addr711);
                                                }
                                                §§push(§§pop());
                                                if(!(_loc12_ && Boolean(param2)))
                                                {
                                                   _loc9_ = §§pop();
                                                   if(!(_loc12_ && Boolean(param2)))
                                                   {
                                                      §§goto(addr588);
                                                   }
                                                   §§goto(addr725);
                                                }
                                                §§goto(addr748);
                                             }
                                             §§push(§§pop().department);
                                          }
                                       }
                                       §§push(0);
                                       if(!_loc12_)
                                       {
                                          _loc8_ = §§pop();
                                          if(_loc13_)
                                          {
                                             §§push(0);
                                             if(!_loc12_)
                                             {
                                                §§goto(addr387);
                                             }
                                             §§goto(addr692);
                                          }
                                       }
                                       §§goto(addr600);
                                    }
                                    var _loc10_:* = §§pop();
                                    if(!_loc12_)
                                    {
                                       §§push(ServerTagConstants.FIRE_DEPARTMENT);
                                       if(!(_loc12_ && Boolean(this)))
                                       {
                                          §§push(_loc10_);
                                          if(_loc13_)
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc12_ && Boolean(param3))
                                                {
                                                }
                                                addr689:
                                                if(_loc13_)
                                                {
                                                   §§goto(addr692);
                                                }
                                                §§goto(addr703);
                                             }
                                             else
                                             {
                                                §§push(ServerTagConstants.POLICE_DEPARTMENT);
                                                if(!_loc12_)
                                                {
                                                   §§push(_loc10_);
                                                   if(_loc13_)
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(!(_loc12_ && Boolean(param1)))
                                                         {
                                                            §§push(1);
                                                            if(_loc13_)
                                                            {
                                                               addr676:
                                                            }
                                                         }
                                                         §§goto(addr689);
                                                      }
                                                      else
                                                      {
                                                         §§push(ServerTagConstants.HOSPITAL);
                                                      }
                                                   }
                                                }
                                             }
                                             addr681:
                                             §§push(2);
                                             if(_loc13_)
                                             {
                                             }
                                             §§goto(addr689);
                                          }
                                          addr680:
                                          if(§§pop() === §§pop())
                                          {
                                             §§goto(addr681);
                                          }
                                          else
                                          {
                                             §§push(3);
                                          }
                                          §§goto(addr689);
                                       }
                                       §§goto(addr680);
                                       §§push(_loc10_);
                                    }
                                    §§push(0);
                                    if(!(_loc13_ || Boolean(param2)))
                                    {
                                       §§goto(addr676);
                                    }
                                    §§goto(addr689);
                                 }
                                 §§push(_loc9_);
                                 if(!(_loc12_ && Boolean(param3)))
                                 {
                                    §§goto(addr703);
                                 }
                                 §§goto(addr748);
                              }
                              addr845:
                              §§goto(addr803);
                              §§push(_loc7_);
                           }
                           _loc8_ = §§pop();
                           if(!_loc12_)
                           {
                              §§goto(addr600);
                           }
                           §§goto(addr620);
                        }
                        §§push(_loc5_.configSpecialization);
                        if(_loc13_)
                        {
                           §§push(§§pop().id);
                           if(!_loc12_)
                           {
                              §§push(param2.configSpecialisation.id);
                              if(_loc13_ || Boolean(param3))
                              {
                                 if(§§pop() != §§pop())
                                 {
                                    if(_loc13_ || Boolean(param1))
                                    {
                                       §§push(_loc5_.configSpecialization);
                                       if(!_loc12_)
                                       {
                                          §§push(§§pop().slotMaxValue);
                                          if(_loc13_ || Boolean(this))
                                          {
                                             §§push(0.5);
                                             if(_loc13_ || Boolean(param1))
                                             {
                                                §§push(§§pop() * §§pop());
                                                if(!_loc12_)
                                                {
                                                   §§goto(addr252);
                                                }
                                                §§goto(addr774);
                                             }
                                             else
                                             {
                                                §§goto(addr467);
                                             }
                                          }
                                          §§goto(addr518);
                                       }
                                       §§goto(addr604);
                                    }
                                    §§goto(addr568);
                                 }
                                 else
                                 {
                                    §§push(_loc5_.configSpecialization);
                                    if(_loc13_ || Boolean(param3))
                                    {
                                       §§push(§§pop().slotMaxValue);
                                       if(!(_loc12_ && Boolean(this)))
                                       {
                                          §§push(§§pop());
                                          if(_loc13_)
                                          {
                                             _loc7_ = §§pop();
                                             if(!_loc12_)
                                             {
                                                §§goto(addr282);
                                             }
                                             else
                                             {
                                                §§goto(addr411);
                                             }
                                          }
                                          §§goto(addr768);
                                       }
                                       §§goto(addr600);
                                    }
                                    §§goto(addr692);
                                 }
                              }
                              §§goto(addr803);
                           }
                           §§goto(addr449);
                        }
                        §§goto(addr287);
                     }
                     §§push(_loc4_);
                     if(!(_loc12_ && Boolean(param3)))
                     {
                        §§goto(addr845);
                     }
                     §§goto(addr811);
                  }
                  §§pop();
                  if(!_loc12_)
                  {
                     §§goto(addr96);
                     §§push(Boolean(param2));
                  }
                  §§goto(addr725);
               }
               §§goto(addr96);
            }
            §§goto(addr856);
         }
         if(param1.slotVector.length - 1 <= param3)
         {
            §§goto(addr44);
         }
         addr856:
         return Math.round(_loc4_ / (param1.maxSuccessPoints / 100));
      }
      
      public function calculateTempReward(param1:EmergencyInfoVo, param2:ProfessionalDTO) : ConfigGoodDTO
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc3_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc5_:ProfessionalAttributeDTO = null;
         var _loc6_:* = 0;
         §§push(param1.luckPoints);
         if(_loc9_ || Boolean(param2))
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         for each(_loc5_ in param2.attributes)
         {
            if(_loc5_.config.attributeType == ServerProfessionalConstants.ATTRIBUTE_LUCK)
            {
               if(!(_loc10_ && Boolean(this)))
               {
                  §§push(_loc4_);
                  if(!(_loc10_ && Boolean(param2)))
                  {
                     §§push(§§pop() + _loc5_.attributePoints);
                     if(!_loc10_)
                     {
                        §§push(§§pop());
                     }
                  }
                  _loc4_ = §§pop();
               }
               break;
            }
         }
         if(!_loc10_)
         {
            §§push(_loc4_);
            if(_loc9_)
            {
               if(§§pop() == 0)
               {
                  if(!_loc10_)
                  {
                     _loc3_ = param1.rewardTypeThresholds[0];
                     if(_loc9_ || Boolean(param2))
                     {
                     }
                     §§goto(addr193);
                  }
               }
               else
               {
                  §§push(_loc4_);
                  if(_loc10_ && Boolean(_loc3_))
                  {
                  }
                  loop1:
                  while(true)
                  {
                     if(§§pop() > param1.rewardTypeThresholds[_loc6_].threshold)
                     {
                        if(_loc9_ || Boolean(this))
                        {
                           _loc3_ = param1.rewardTypeThresholds[_loc6_];
                        }
                        break;
                     }
                     _loc6_++;
                     if(_loc9_ || Boolean(this))
                     {
                        addr179:
                        while(true)
                        {
                           §§push(_loc6_);
                           addr180:
                           while(true)
                           {
                              if(§§pop() >= param1.rewardTypeThresholds.length)
                              {
                                 break loop1;
                              }
                              §§push(_loc4_);
                              continue loop1;
                           }
                        }
                        addr179:
                     }
                     break;
                  }
               }
               §§goto(addr184);
            }
            if(§§pop() > param1.luckMaxPoints)
            {
               if(!(_loc10_ && Boolean(_loc3_)))
               {
                  _loc3_ = param1.rewardTypeThresholds[param1.rewardTypeThresholds.length - 1];
               }
               else
               {
                  §§goto(addr179);
               }
               addr184:
               if(_loc3_)
               {
                  if(_loc9_ || Boolean(this))
                  {
                     addr193:
                     return this._configProxy.config.goods[_loc3_.value];
                  }
               }
               return null;
            }
            §§push(0);
            if(_loc9_)
            {
               _loc6_ = §§pop();
               if(_loc10_)
               {
               }
               §§goto(addr179);
            }
            §§goto(addr180);
         }
         §§goto(addr179);
      }
      
      public function calculateTempRewardAmount(param1:EmergencyInfoVo, param2:ProfessionalDTO) : Number
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc3_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc5_:ProfessionalAttributeDTO = null;
         var _loc6_:* = 0;
         §§push(param1.efficiencyPoints);
         if(!(_loc10_ && Boolean(param1)))
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         for each(_loc5_ in param2.attributes)
         {
            if(_loc5_.config.attributeType == ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY)
            {
               if(!_loc10_)
               {
                  §§push(_loc4_);
                  if(_loc9_ || Boolean(param1))
                  {
                     §§push(§§pop() + _loc5_.attributePoints);
                     if(_loc9_)
                     {
                        §§push(§§pop());
                     }
                  }
                  _loc4_ = §§pop();
               }
               break;
            }
         }
         if(!_loc10_)
         {
            §§push(_loc4_);
            if(!_loc10_)
            {
               if(§§pop() == 0)
               {
                  if(!_loc10_)
                  {
                     _loc3_ = param1.rewardAmountThresholds[0];
                     if(_loc9_)
                     {
                     }
                     §§goto(addr191);
                  }
                  else
                  {
                     addr174:
                     loop1:
                     while(true)
                     {
                        §§push(_loc6_);
                        addr175:
                        while(§§pop() < param1.rewardAmountThresholds.length)
                        {
                           §§push(_loc4_);
                           continue loop1;
                        }
                     }
                     addr174:
                  }
                  §§goto(addr179);
               }
               else
               {
                  §§push(_loc4_);
                  if(_loc9_ || Boolean(_loc3_))
                  {
                     if(§§pop() >= param1.efficiencyMaxPoints)
                     {
                        if(!(_loc10_ && Boolean(_loc3_)))
                        {
                           _loc3_ = param1.rewardAmountThresholds[param1.rewardAmountThresholds.length - 1];
                        }
                        else
                        {
                           §§goto(addr174);
                        }
                        §§goto(addr179);
                     }
                     else
                     {
                        §§push(0);
                        if(!(_loc10_ && Boolean(param2)))
                        {
                           _loc6_ = §§pop();
                           if(_loc10_)
                           {
                           }
                           §§goto(addr179);
                        }
                     }
                     §§goto(addr175);
                  }
               }
            }
            while(true)
            {
               if(§§pop() >= param1.rewardAmountThresholds[_loc6_].threshold)
               {
                  if(_loc9_ || Boolean(this))
                  {
                     _loc3_ = param1.rewardAmountThresholds[_loc6_];
                  }
                  §§goto(addr174);
               }
               _loc6_++;
               if(_loc9_ || Boolean(param1))
               {
                  §§goto(addr174);
               }
               addr179:
               if(_loc3_)
               {
                  if(!(_loc10_ && Boolean(this)))
                  {
                     return _loc3_.value;
                  }
               }
               addr191:
               return 0;
            }
         }
         §§goto(addr174);
      }
      
      public function assignProfessionalToSlot(param1:BillboardObjectVo, param2:int) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:SlotProfessionalVo = null;
         var _loc3_:EmergencyInfoVo = this.getEmergencyInfo(param1);
         for each(_loc4_ in _loc3_.slotVector)
         {
            §§push(_loc4_.slotNo == param2);
            if(!(_loc8_ && Boolean(param2)))
            {
               addr74:
               if(§§pop())
               {
                  if(_loc7_)
                  {
                  }
                  addr73:
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(_loc7_ || Boolean(this))
                  {
                     addr89:
                     _loc4_.isTemporary = false;
                  }
                  break;
               }
               continue;
            }
            §§pop();
            if(_loc7_ || Boolean(this))
            {
               §§push(_loc4_.isTemporary);
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§goto(addr73);
               }
               §§goto(addr74);
            }
            §§goto(addr89);
         }
         if(!(_loc8_ && Boolean(param2)))
         {
            this.updateEmergencyAfterSlotChange(_loc3_);
         }
      }
      
      public function assignTemporaryProfessionalToSlot(param1:BillboardObjectVo, param2:int, param3:Number) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc5_:ProfessionalDTO = null;
         var _loc6_:ProfessionalDTO = null;
         var _loc7_:SlotProfessionalVo = null;
         var _loc4_:EmergencyInfoVo = this.getEmergencyInfo(param1);
         var _loc8_:int = 0;
         for each(_loc6_ in _loc4_.possibleProfessionals)
         {
            if(_loc6_.id == param3)
            {
               _loc5_ = _loc6_;
               break;
            }
         }
         if(_loc10_ || Boolean(this))
         {
            _loc8_ = 0;
         }
         for each(_loc7_ in _loc4_.slotVector)
         {
            if(_loc7_.slotNo == param2)
            {
               if(_loc10_)
               {
                  _loc7_.professional = _loc5_;
                  if(_loc10_ || Boolean(param3))
                  {
                     _loc7_.isTemporary = true;
                  }
               }
               break;
            }
         }
         if(!(_loc11_ && Boolean(param2)))
         {
            this.updateEmergencyAfterSlotChange(_loc4_);
         }
      }
      
      public function removeProfessionalFromSlot(param1:BillboardObjectVo, param2:int) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:SlotProfessionalVo = null;
         var _loc3_:EmergencyInfoVo = this.getEmergencyInfo(param1);
         for each(_loc4_ in _loc3_.slotVector)
         {
            if(_loc4_.slotNo == param2)
            {
               if(!_loc7_)
               {
                  _loc4_.professional = null;
               }
               break;
            }
         }
         if(!(_loc7_ && Boolean(param1)))
         {
            this.updateEmergencyAfterSlotChange(_loc3_);
         }
      }
      
      public function removeTemporaryProfessionals(param1:BillboardObjectVo) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:SlotProfessionalVo = null;
         var _loc2_:EmergencyInfoVo = this.getEmergencyInfo(param1);
         for each(_loc3_ in _loc2_.slotVector)
         {
            if(_loc7_ || Boolean(this))
            {
               if(_loc3_.isTemporary)
               {
                  if(_loc6_)
                  {
                  }
                  addr66:
                  _loc3_.isTemporary = false;
                  break;
               }
               continue;
            }
            _loc3_.professional = null;
            if(_loc6_)
            {
            }
            §§goto(addr66);
         }
         if(_loc7_)
         {
            this.updateEmergencyAfterSlotChange(_loc2_);
         }
      }
      
      private function addEmergency(param1:BillboardObjectVo) : EmergencyInfoVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc4_:SlotProfessionalVo = null;
         var _loc5_:EmergencyRequirementDTO = null;
         var _loc2_:EmergencyInfoVo = new EmergencyInfoVo(param1);
         if(!(_loc9_ && Boolean(_loc2_)))
         {
            _loc2_.requiredFireGrade = this.getRequiredSecurityGrade(_loc2_.emergencyDTO,ServerTagConstants.FIRE_DEPARTMENT);
            if(!(_loc9_ && _loc3_))
            {
               _loc2_.requiredPoliceGrade = this.getRequiredSecurityGrade(_loc2_.emergencyDTO,ServerTagConstants.POLICE_DEPARTMENT);
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  _loc2_.requiredHospitalGrade = this.getRequiredSecurityGrade(_loc2_.emergencyDTO,ServerTagConstants.HOSPITAL);
                  if(_loc8_ || Boolean(param1))
                  {
                     _loc2_.currentFireGrade = this._securityMatrixProxy.getCurrentSecGradeByDepartment(param1.buildingDTO.id,ServerTagConstants.FIRE_DEPARTMENT);
                     if(_loc8_)
                     {
                        _loc2_.currentPoliceGrade = this._securityMatrixProxy.getCurrentSecGradeByDepartment(param1.buildingDTO.id,ServerTagConstants.POLICE_DEPARTMENT);
                        if(!_loc9_)
                        {
                           _loc2_.currentHospitalGrade = this._securityMatrixProxy.getCurrentSecGradeByDepartment(param1.buildingDTO.id,ServerTagConstants.HOSPITAL);
                           if(!_loc9_)
                           {
                              _loc2_.maxSuccessPercent = this.calculateMaxSuccess(_loc2_);
                              if(_loc8_ || _loc3_)
                              {
                              }
                           }
                           _loc2_.currentSuccessPercent = this.calculateCurrentSuccess(_loc2_);
                           if(_loc8_ || _loc3_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            var _loc3_:Vector.<SlotProfessionalVo> = new Vector.<SlotProfessionalVo>();
            addr141:
            for each(_loc5_ in _loc2_.emergencyDTO.config.emergencyRequirements)
            {
               _loc4_ = new SlotProfessionalVo();
               _loc4_.slotNo = _loc5_.slotNumber;
               if(!_loc9_)
               {
                  _loc3_.push(_loc4_);
               }
            }
            if(_loc8_ || Boolean(param1))
            {
               _loc2_.slotVector = _loc3_;
               if(!_loc9_)
               {
                  _loc2_.efficiencyPercent = this.calculateAttributes(_loc2_,ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY);
                  if(_loc8_ || Boolean(_loc3_))
                  {
                  }
                  §§goto(addr297);
               }
               addr270:
               _loc2_.currentRewardAmount = this.calculateCurrentCoinAmount(_loc2_);
               if(!_loc9_)
               {
                  addr284:
                  _loc2_.showZoneLayer = this._storageProxy.userdata.showEmergencyZoneLayer;
                  if(_loc8_ || Boolean(this))
                  {
                     §§goto(addr297);
                  }
               }
               §§goto(addr297);
            }
            _loc2_.luckPercent = this.calculateAttributes(_loc2_,ServerProfessionalConstants.ATTRIBUTE_LUCK);
            if(_loc8_ || Boolean(this))
            {
               _loc2_.goofyPercent = this.calculateAttributes(_loc2_,ServerProfessionalConstants.ATTRIBUTE_GOOFINESS);
               if(_loc9_ && Boolean(_loc2_))
               {
               }
               §§goto(addr284);
            }
            _loc2_.rewardAmountThresholds = this.getThresholds(_loc2_,ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY);
            if(!_loc9_)
            {
               _loc2_.rewardTypeThresholds = this.getThresholds(_loc2_,ServerProfessionalConstants.ATTRIBUTE_LUCK);
               if(!(_loc9_ && Boolean(param1)))
               {
                  _loc2_.currentReward = this.calculateCurrentReward(_loc2_);
                  if(_loc9_)
                  {
                  }
               }
               addr297:
               this._emergencyDictionary[param1.buildingDTO.id] = _loc2_;
               return _loc2_;
            }
            §§goto(addr270);
         }
         _loc2_.possibleProfessionals = this.getAvailableProfessionals(_loc2_);
         §§goto(addr141);
      }
      
      public function renewProfessionalsInAllEmergencies() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:EmergencyInfoVo = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this._emergencyDictionary)
         {
            if(_loc4_ || Boolean(this))
            {
               if(_loc1_)
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     _loc1_.possibleProfessionals = this.getAvailableProfessionals(_loc1_);
                  }
               }
            }
         }
      }
      
      private function getAvailableProfessionals(param1:EmergencyInfoVo) : Vector.<ProfessionalDTO>
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:SlotProfessionalVo = null;
         var _loc4_:ProfessionalDTO = null;
         var _loc2_:Vector.<ProfessionalDTO> = this._professionalProxy.allAvailableProfessionals;
         if(_loc10_)
         {
            if(!param1.slotVector.length)
            {
            }
            §§goto(addr113);
         }
         for each(_loc3_ in param1.slotVector)
         {
            if(!_loc9_)
            {
               if(!_loc3_.professional)
               {
                  continue;
               }
               if(!_loc10_)
               {
                  continue;
               }
            }
            var _loc7_:int = 0;
            if(!_loc9_)
            {
               for each(_loc4_ in _loc2_)
               {
                  if(_loc10_ || Boolean(_loc3_))
                  {
                     if(_loc3_.professional.id == _loc4_.id)
                     {
                        if(_loc10_ || Boolean(this))
                        {
                           _loc2_.splice(_loc2_.indexOf(_loc4_),1);
                        }
                     }
                  }
               }
            }
         }
         addr113:
         return _loc2_;
      }
      
      private function getThresholds(param1:EmergencyInfoVo, param2:String) : Vector.<ConfigProfessionalAttributeThresholdDTO>
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc4_:* = null;
         var _loc5_:ConfigProfessionalAttributeDTO = null;
         var _loc6_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc3_:Vector.<ConfigProfessionalAttributeThresholdDTO> = new Vector.<ConfigProfessionalAttributeThresholdDTO>();
         §§push(param2);
         while(true)
         {
            var _loc7_:* = §§pop();
            if(_loc11_ || Boolean(param2))
            {
               §§push(ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY);
               if(!_loc12_)
               {
                  §§push(_loc7_);
                  if(!_loc12_)
                  {
                     addr99:
                     if(§§pop() === §§pop())
                     {
                        if(_loc12_ && Boolean(param2))
                        {
                        }
                        addr107:
                        if(_loc11_)
                        {
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(ServerProfessionalConstants.REWARD_AMOUNT);
                                 if(_loc11_ || Boolean(_loc3_))
                                 {
                                    §§push(§§pop());
                                    if(_loc11_)
                                    {
                                       _loc4_ = §§pop();
                                       if(!_loc12_)
                                       {
                                          break;
                                       }
                                       addr57:
                                       break;
                                    }
                                 }
                                 continue;
                              case 1:
                                 §§push(ServerProfessionalConstants.REWARD_TIER);
                                 if(!_loc12_)
                                 {
                                    §§push(§§pop());
                                    if(!_loc11_)
                                    {
                                       continue;
                                    }
                                 }
                                 _loc4_ = §§pop();
                                 if(_loc11_)
                                 {
                                    §§goto(addr57);
                                 }
                                 §§goto(addr191);
                           }
                           §§push(0);
                        }
                        break;
                     }
                     §§push(ServerProfessionalConstants.ATTRIBUTE_LUCK);
                     §§push(1);
                     if(!_loc12_)
                     {
                        addr102:
                     }
                     §§goto(addr107);
                  }
                  addr98:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr99);
                  }
                  else
                  {
                     §§push(2);
                  }
                  §§goto(addr107);
               }
               §§goto(addr98);
               §§push(_loc7_);
            }
            §§push(0);
            if(!_loc11_)
            {
               §§goto(addr102);
            }
            §§goto(addr107);
         }
         _loc7_ = §§pop();
         if(!(_loc12_ && Boolean(this)))
         {
            for each(_loc5_ in this._configProxy.config.professionalAttributes)
            {
               if(_loc5_.attributeType == param2)
               {
                  if(!(_loc12_ && Boolean(param2)))
                  {
                     var _loc9_:int = 0;
                     if(_loc11_)
                     {
                        for each(_loc6_ in _loc5_.attributeThresholds)
                        {
                           if(_loc6_.type == _loc4_)
                           {
                              if(_loc11_)
                              {
                                 _loc3_.push(_loc6_);
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         if(_loc11_)
         {
            _loc3_.sort(this.sortThresholds);
         }
         addr191:
         return _loc3_;
      }
      
      public function sortThresholds(param1:ConfigProfessionalAttributeThresholdDTO, param2:ConfigProfessionalAttributeThresholdDTO) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§goto(addr42);
         }
         §§push(1);
         if(_loc4_)
         {
            addr42:
            §§push(param1.threshold);
            if(!(_loc3_ && Boolean(param2)))
            {
               §§push(param2.threshold);
               if(_loc4_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(_loc4_)
                     {
                     }
                     §§goto(addr76);
                  }
                  §§goto(addr74);
               }
               if(§§pop() < §§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(-1);
                     if(_loc4_ || _loc3_)
                     {
                        addr74:
                        §§push(param1.threshold);
                        if(_loc4_)
                        {
                           return param2.threshold;
                        }
                     }
                  }
                  §§goto(addr76);
               }
               addr76:
               return §§pop();
               return 0;
            }
         }
         §§goto(addr76);
      }
      
      private function calculateAttributes(param1:EmergencyInfoVo, param2:String) : Number
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc5_:SlotProfessionalVo = null;
         var _loc6_:ConfigProfessionalAttributeDTO = null;
         var _loc7_:ProfessionalAttributeDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = 0;
         var _loc8_:int = 0;
         var _loc9_:* = param1.slotVector;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc9_,_loc8_));
            if(!(_loc12_ && Boolean(_loc3_)))
            {
               if(§§pop())
               {
                  _loc5_ = §§nextvalue(_loc8_,_loc9_);
                  if(_loc5_.professional)
                  {
                     if(_loc13_ || Boolean(_loc3_))
                     {
                        var _loc10_:int = 0;
                        if(_loc13_ || Boolean(param2))
                        {
                           for each(_loc7_ in _loc5_.professional.attributes)
                           {
                              if(_loc7_.config.attributeType == param2)
                              {
                                 if(!(_loc12_ && Boolean(param2)))
                                 {
                                    §§push(_loc4_);
                                    if(!_loc12_)
                                    {
                                       §§push(§§pop() + _loc7_.attributePoints);
                                       if(!(_loc12_ && Boolean(param2)))
                                       {
                                          §§push(§§pop());
                                       }
                                    }
                                    _loc4_ = §§pop();
                                 }
                              }
                           }
                        }
                     }
                  }
                  continue;
               }
               if(!_loc12_)
               {
                  if(!_loc12_)
                  {
                     _loc8_ = 0;
                  }
                  _loc9_ = this._configProxy.config.professionalAttributes;
                  while(true)
                  {
                     §§push(§§hasnext(_loc9_,_loc8_));
                     break loop0;
                  }
               }
               if(_loc13_)
               {
                  §§push(param2);
                  if(_loc13_ || Boolean(_loc3_))
                  {
                     §§push(ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY);
                     if(_loc13_ || Boolean(_loc3_))
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc13_)
                           {
                              param1.efficiencyMaxPoints = _loc3_;
                              if(_loc13_ || Boolean(param1))
                              {
                                 param1.efficiencyPoints = _loc4_;
                                 if(_loc12_ && Boolean(param2))
                                 {
                                 }
                              }
                              addr254:
                              param1.goofyMaxPoints = _loc3_;
                              if(_loc12_ && Boolean(param1))
                              {
                              }
                           }
                           param1.goofyPoints = _loc4_;
                           if(_loc13_)
                           {
                           }
                           §§goto(addr290);
                        }
                        §§push(param2);
                        if(_loc12_)
                        {
                        }
                        addr244:
                        if(§§pop() == ServerProfessionalConstants.ATTRIBUTE_GOOFINESS)
                        {
                           if(!(_loc12_ && Boolean(param2)))
                           {
                              §§goto(addr254);
                           }
                           §§goto(addr290);
                        }
                        addr269:
                        §§push(_loc4_);
                        if(_loc13_ || Boolean(this))
                        {
                           §§push(_loc3_);
                           if(_loc13_)
                           {
                              if(§§pop() > §§pop())
                              {
                                 if(!_loc12_)
                                 {
                                    §§goto(addr290);
                                 }
                              }
                              §§goto(addr300);
                           }
                           §§goto(addr309);
                        }
                        §§goto(addr290);
                     }
                     addr219:
                     if(§§pop() == §§pop())
                     {
                        if(_loc13_ || Boolean(_loc3_))
                        {
                           param1.luckMaxPoints = _loc3_;
                           if(_loc13_)
                           {
                              param1.luckPoints = _loc4_;
                              if(_loc12_ && Boolean(this))
                              {
                              }
                              addr290:
                              §§push(_loc3_);
                              if(_loc13_ || Boolean(param2))
                              {
                                 _loc4_ = §§pop();
                                 addr300:
                                 §§push(_loc4_);
                                 if(!(_loc12_ && Boolean(param1)))
                                 {
                                    addr309:
                                    §§push(§§pop() / _loc3_);
                                 }
                              }
                              return §§pop();
                           }
                        }
                        §§goto(addr300);
                     }
                     else
                     {
                        §§goto(addr244);
                        §§push(param2);
                     }
                     §§goto(addr269);
                  }
                  §§push(ServerProfessionalConstants.ATTRIBUTE_LUCK);
                  if(_loc13_ || Boolean(param1))
                  {
                     §§goto(addr219);
                  }
                  §§goto(addr244);
               }
               §§goto(addr269);
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc6_ = §§nextvalue(_loc8_,_loc9_);
               if(_loc6_.attributeType != param2)
               {
                  continue;
               }
               if(!(_loc12_ && Boolean(param1)))
               {
                  _loc3_ = _loc6_.attributeThresholds.length * _loc6_.maxCap;
               }
            }
            §§goto(addr162);
         }
      }
      
      private function calculateCurrentSuccess(param1:EmergencyInfoVo) : Number
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc5_:* = NaN;
         var _loc6_:ProfessionalDTO = null;
         var _loc7_:EmergencyRequirementDTO = null;
         var _loc8_:SlotProfessionalVo = null;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         for each(_loc7_ in param1.emergencyDTO.config.emergencyRequirements)
         {
            _loc6_ = null;
            if(!_loc14_)
            {
               addr77:
               §§push(0);
               if(_loc13_)
               {
                  §§push(§§pop());
                  if(!_loc14_)
                  {
                     _loc5_ = §§pop();
                     if(_loc13_ || Boolean(_loc2_))
                     {
                        if(param1.slotVector.length)
                        {
                           if(_loc14_ && Boolean(_loc2_))
                           {
                           }
                           _loc6_ = null;
                           addr866:
                           continue;
                        }
                        addr848:
                        §§push(_loc2_);
                        if(!(_loc14_ && Boolean(this)))
                        {
                           §§push(§§pop() + _loc5_);
                           if(_loc14_)
                           {
                           }
                        }
                        addr861:
                        _loc2_ = §§pop();
                        if(_loc13_)
                        {
                        }
                        §§goto(addr866);
                     }
                     if(!_loc6_)
                     {
                        continue;
                     }
                     §§goto(addr866);
                  }
                  §§goto(addr861);
                  §§push(§§pop());
               }
               for each(_loc8_ in param1.slotVector)
               {
                  if(_loc8_.slotNo == _loc7_.slotNumber)
                  {
                     _loc6_ = _loc8_.professional;
                     break;
                  }
               }
               if(_loc13_ || Boolean(this))
               {
                  if(_loc6_)
                  {
                     if(_loc13_)
                     {
                        §§push(_loc6_.configSpecialisation.department);
                        if(!_loc14_)
                        {
                           if(§§pop() == _loc7_.configSpecialization.department)
                           {
                              if(_loc13_)
                              {
                                 §§push(_loc7_.configSpecialization);
                                 if(!_loc14_)
                                 {
                                    §§push(§§pop().rank);
                                    if(_loc13_)
                                    {
                                       §§push(_loc6_.configSpecialisation);
                                       if(!(_loc14_ && Boolean(this)))
                                       {
                                          §§push(§§pop().rank);
                                          if(_loc13_)
                                          {
                                             §§push(§§pop() - §§pop());
                                             if(!(_loc14_ && Boolean(_loc2_)))
                                             {
                                                §§push(0);
                                                if(!_loc14_)
                                                {
                                                   if(§§pop() <= §§pop())
                                                   {
                                                      if(_loc13_)
                                                      {
                                                         §§push(_loc7_.configSpecialization);
                                                         if(!_loc14_)
                                                         {
                                                            §§push(§§pop().rank);
                                                            if(!_loc14_)
                                                            {
                                                               §§push(_loc6_.configSpecialisation);
                                                               if(_loc13_)
                                                               {
                                                                  §§push(§§pop().rank);
                                                                  if(!_loc14_)
                                                                  {
                                                                     if(§§pop() == §§pop())
                                                                     {
                                                                        if(!(_loc14_ && Boolean(param1)))
                                                                        {
                                                                           §§push(_loc7_.configSpecialization);
                                                                           if(_loc14_ && Boolean(_loc2_))
                                                                           {
                                                                              addr268:
                                                                              §§push(§§pop().rank);
                                                                              if(!(_loc14_ && Boolean(_loc2_)))
                                                                              {
                                                                                 §§push(_loc6_.configSpecialisation);
                                                                                 if(_loc14_ && Boolean(_loc2_))
                                                                                 {
                                                                                 }
                                                                                 addr715:
                                                                                 §§push(§§pop() - §§pop());
                                                                                 if(!_loc14_)
                                                                                 {
                                                                                    addr821:
                                                                                    §§push(0);
                                                                                    if(_loc13_)
                                                                                    {
                                                                                       addr721:
                                                                                       if(§§pop() <= §§pop())
                                                                                       {
                                                                                          if(_loc13_ || Boolean(this))
                                                                                          {
                                                                                             addr729:
                                                                                             §§push(_loc5_);
                                                                                             if(_loc13_ || Boolean(_loc3_))
                                                                                             {
                                                                                                addr737:
                                                                                                §§push(§§pop());
                                                                                                if(!(_loc14_ && Boolean(this)))
                                                                                                {
                                                                                                   addr745:
                                                                                                   _loc5_ = §§pop();
                                                                                                   if(_loc14_)
                                                                                                   {
                                                                                                      addr847:
                                                                                                      §§push(_loc5_);
                                                                                                      if(!(_loc14_ && Boolean(this)))
                                                                                                      {
                                                                                                         addr838:
                                                                                                         §§push(§§pop() * 0.25);
                                                                                                         if(_loc13_ || Boolean(this))
                                                                                                         {
                                                                                                            addr846:
                                                                                                            §§push(§§pop());
                                                                                                         }
                                                                                                      }
                                                                                                      _loc5_ = §§pop();
                                                                                                   }
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   addr801:
                                                                                                   _loc5_ = §§pop();
                                                                                                   if(!(_loc14_ && Boolean(this)))
                                                                                                   {
                                                                                                      addr809:
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          addr774:
                                                                                          §§push(_loc5_);
                                                                                          if(_loc13_ || Boolean(this))
                                                                                          {
                                                                                             addr782:
                                                                                             §§push(0.5);
                                                                                             if(_loc13_ || Boolean(param1))
                                                                                             {
                                                                                                §§push(§§pop() * §§pop());
                                                                                                if(_loc13_)
                                                                                                {
                                                                                                   addr793:
                                                                                                   §§push(§§pop());
                                                                                                   if(!(_loc13_ || Boolean(_loc2_)))
                                                                                                   {
                                                                                                      §§goto(addr846);
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr801);
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                §§goto(addr838);
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr847);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(_loc4_);
                                                                                          if(!_loc14_)
                                                                                          {
                                                                                             addr752:
                                                                                             §§push(_loc3_);
                                                                                             if(_loc14_)
                                                                                             {
                                                                                             }
                                                                                             addr812:
                                                                                             §§push(§§pop() - §§pop());
                                                                                             if(_loc13_ || Boolean(this))
                                                                                             {
                                                                                                §§push(2);
                                                                                             }
                                                                                             §§goto(addr847);
                                                                                          }
                                                                                       }
                                                                                       addr811:
                                                                                       §§goto(addr812);
                                                                                       §§push(_loc3_);
                                                                                    }
                                                                                    if(§§pop() == §§pop())
                                                                                    {
                                                                                       if(!(_loc14_ && Boolean(this)))
                                                                                       {
                                                                                          §§goto(addr847);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§push(1);
                                                                                 if(_loc13_ || Boolean(param1))
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr821);
                                                                              }
                                                                           }
                                                                           addr701:
                                                                           _loc3_ = §§pop();
                                                                           if(_loc13_)
                                                                           {
                                                                              addr704:
                                                                              §§push(_loc4_);
                                                                              if(!_loc14_)
                                                                              {
                                                                                 addr707:
                                                                                 §§push(_loc3_);
                                                                                 if(!(_loc14_ && Boolean(_loc3_)))
                                                                                 {
                                                                                    §§goto(addr715);
                                                                                 }
                                                                              }
                                                                              §§goto(addr811);
                                                                           }
                                                                           §§goto(addr847);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(_loc7_.configSpecialization);
                                                                        if(!_loc14_)
                                                                        {
                                                                           §§goto(addr268);
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               §§push(§§pop().rank);
                                                               if(!(_loc14_ && Boolean(_loc2_)))
                                                               {
                                                                  if(§§pop() < §§pop())
                                                                  {
                                                                     if(_loc13_)
                                                                     {
                                                                        §§push(_loc7_.configSpecialization);
                                                                        if(!(_loc13_ || Boolean(param1)))
                                                                        {
                                                                           addr382:
                                                                           §§push(§§pop().slotMaxValue);
                                                                           if(!(_loc14_ && Boolean(param1)))
                                                                           {
                                                                              §§push(0.5);
                                                                              if(!_loc14_)
                                                                              {
                                                                                 addr393:
                                                                                 §§push(§§pop() * §§pop());
                                                                                 if(_loc13_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr838);
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr469:
                                                                                 §§push(§§pop() * §§pop());
                                                                                 if(_loc13_ || Boolean(_loc3_))
                                                                                 {
                                                                                    addr477:
                                                                                    §§push(§§pop());
                                                                                    if(!(_loc14_ && Boolean(_loc3_)))
                                                                                    {
                                                                                       addr485:
                                                                                       _loc5_ = §§pop();
                                                                                       if(_loc14_ && Boolean(_loc3_))
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr847);
                                                                                    }
                                                                                    §§goto(addr745);
                                                                                 }
                                                                              }
                                                                              §§goto(addr801);
                                                                           }
                                                                        }
                                                                        addr549:
                                                                        _loc3_ = §§pop();
                                                                        if(_loc13_ || Boolean(_loc2_))
                                                                        {
                                                                        }
                                                                     }
                                                                     §§goto(addr729);
                                                                  }
                                                                  addr324:
                                                               }
                                                               addr695:
                                                               if(§§pop() == §§pop())
                                                               {
                                                                  if(_loc13_)
                                                                  {
                                                                  }
                                                                  §§goto(addr847);
                                                               }
                                                               §§goto(addr704);
                                                            }
                                                            addr681:
                                                            switch(§§pop())
                                                            {
                                                               case 0:
                                                                  §§push(param1.currentFireGrade);
                                                                  if(_loc13_)
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc13_)
                                                                     {
                                                                        addr502:
                                                                        _loc3_ = §§pop();
                                                                        if(_loc13_ || Boolean(_loc3_))
                                                                        {
                                                                           §§push(param1.requiredFireGrade);
                                                                           if(_loc13_ || Boolean(this))
                                                                           {
                                                                              addr519:
                                                                              §§push(§§pop());
                                                                              if(!(_loc14_ && Boolean(this)))
                                                                              {
                                                                                 _loc4_ = §§pop();
                                                                                 if(_loc14_ && Boolean(this))
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr811);
                                                                              }
                                                                              addr692:
                                                                              §§push(-1);
                                                                              if(!_loc14_)
                                                                              {
                                                                                 §§goto(addr695);
                                                                              }
                                                                              §§goto(addr812);
                                                                           }
                                                                           §§goto(addr701);
                                                                        }
                                                                        §§goto(addr809);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr549);
                                                                     }
                                                                  }
                                                                  addr566:
                                                                  §§push(§§pop());
                                                                  if(_loc13_ || Boolean(param1))
                                                                  {
                                                                     _loc4_ = §§pop();
                                                                     if(_loc14_)
                                                                     {
                                                                     }
                                                                     §§goto(addr847);
                                                                  }
                                                                  §§goto(addr692);
                                                               case 1:
                                                                  §§push(param1.currentPoliceGrade);
                                                                  if(_loc13_)
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(!(_loc14_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§goto(addr549);
                                                                     }
                                                                     §§goto(addr566);
                                                                  }
                                                                  §§goto(addr811);
                                                               case 2:
                                                                  §§push(param1.currentHospitalGrade);
                                                                  if(!(_loc14_ && Boolean(param1)))
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc13_)
                                                                     {
                                                                        _loc3_ = §§pop();
                                                                        if(!_loc14_)
                                                                        {
                                                                           §§push(param1.requiredHospitalGrade);
                                                                           if(_loc14_)
                                                                           {
                                                                           }
                                                                           §§goto(addr752);
                                                                        }
                                                                        break;
                                                                     }
                                                                     §§goto(addr811);
                                                                  }
                                                                  §§goto(addr707);
                                                            }
                                                         }
                                                         addr305:
                                                         §§push(§§pop().slotMaxValue);
                                                         if(!(_loc14_ && Boolean(this)))
                                                         {
                                                            §§push(§§pop());
                                                            if(!_loc14_)
                                                            {
                                                               _loc5_ = §§pop();
                                                               if(_loc13_ || Boolean(_loc3_))
                                                               {
                                                                  §§goto(addr324);
                                                               }
                                                               §§goto(addr704);
                                                            }
                                                            §§goto(addr782);
                                                         }
                                                      }
                                                      addr698:
                                                      §§push(0);
                                                      if(!_loc14_)
                                                      {
                                                         §§goto(addr701);
                                                      }
                                                      §§goto(addr707);
                                                   }
                                                   else
                                                   {
                                                      §§push(_loc7_.configSpecialization);
                                                      if(!(_loc14_ && Boolean(_loc2_)))
                                                      {
                                                         §§push(§§pop().rank);
                                                         if(_loc13_ || Boolean(_loc3_))
                                                         {
                                                            §§push(_loc6_.configSpecialisation);
                                                            if(_loc13_ || Boolean(_loc2_))
                                                            {
                                                            }
                                                            addr432:
                                                            §§push(§§pop().rank);
                                                            if(!_loc14_)
                                                            {
                                                               §§push(§§pop() - §§pop());
                                                               if(_loc13_)
                                                               {
                                                                  §§push(2);
                                                                  if(_loc13_)
                                                                  {
                                                                     if(§§pop() == §§pop())
                                                                     {
                                                                        if(_loc13_)
                                                                        {
                                                                           §§push(_loc7_.configSpecialization);
                                                                           if(!(_loc14_ && Boolean(this)))
                                                                           {
                                                                              §§push(§§pop().slotMaxValue);
                                                                              if(_loc13_ || Boolean(this))
                                                                              {
                                                                                 §§goto(addr469);
                                                                                 §§push(0.25);
                                                                              }
                                                                              §§goto(addr519);
                                                                           }
                                                                        }
                                                                        §§goto(addr774);
                                                                     }
                                                                  }
                                                                  §§goto(addr721);
                                                               }
                                                               §§goto(addr477);
                                                            }
                                                            §§goto(addr695);
                                                         }
                                                         §§goto(addr519);
                                                      }
                                                   }
                                                   addr614:
                                                   §§push(§§pop().department);
                                                }
                                                if(§§pop() == §§pop())
                                                {
                                                   if(!_loc14_)
                                                   {
                                                      §§goto(addr774);
                                                   }
                                                }
                                                else
                                                {
                                                   §§goto(addr721);
                                                   §§push(_loc4_);
                                                }
                                                §§goto(addr847);
                                             }
                                             §§push(§§pop());
                                             if(!(_loc14_ && Boolean(param1)))
                                             {
                                                _loc5_ = §§pop();
                                                if(_loc14_ && Boolean(param1))
                                                {
                                                }
                                                §§goto(addr729);
                                             }
                                             §§goto(addr782);
                                          }
                                          §§push(§§pop() - §§pop());
                                          if(!(_loc14_ && Boolean(_loc3_)))
                                          {
                                             §§goto(addr715);
                                          }
                                          §§goto(addr846);
                                       }
                                       §§push(§§pop().rank);
                                       if(!(_loc14_ && Boolean(this)))
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(_loc13_)
                                          {
                                             §§push(1);
                                             if(!_loc14_)
                                             {
                                                if(§§pop() == §§pop())
                                                {
                                                   if(!(_loc14_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(_loc7_.configSpecialization);
                                                      if(!(_loc14_ && Boolean(_loc3_)))
                                                      {
                                                         §§goto(addr382);
                                                      }
                                                      else
                                                      {
                                                         addr422:
                                                         §§push(§§pop().rank);
                                                         if(_loc13_ || Boolean(param1))
                                                         {
                                                            §§goto(addr432);
                                                            §§push(_loc6_.configSpecialisation);
                                                         }
                                                      }
                                                      §§goto(addr502);
                                                   }
                                                   §§goto(addr729);
                                                }
                                                else
                                                {
                                                   §§push(_loc7_.configSpecialization);
                                                   if(_loc13_ || Boolean(this))
                                                   {
                                                      §§goto(addr422);
                                                   }
                                                }
                                                §§goto(addr614);
                                             }
                                             §§goto(addr721);
                                          }
                                          §§goto(addr793);
                                       }
                                       §§goto(addr715);
                                    }
                                    addr598:
                                    §§push(§§pop());
                                    if(!_loc14_)
                                    {
                                       _loc4_ = §§pop();
                                       if(_loc13_ || Boolean(_loc2_))
                                       {
                                       }
                                       §§goto(addr847);
                                    }
                                    §§goto(addr721);
                                 }
                                 §§push(§§pop().id);
                                 if(_loc13_)
                                 {
                                    §§push(_loc6_.configSpecialisation.id);
                                    if(!(_loc14_ && Boolean(this)))
                                    {
                                       if(§§pop() != §§pop())
                                       {
                                          if(_loc13_ || Boolean(_loc3_))
                                          {
                                             §§push(_loc7_.configSpecialization);
                                             if(_loc13_)
                                             {
                                                §§push(§§pop().slotMaxValue);
                                                if(_loc13_)
                                                {
                                                   §§push(0.5);
                                                   if(_loc13_)
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc13_)
                                                      {
                                                         §§push(§§pop());
                                                         if(!(_loc14_ && Boolean(param1)))
                                                         {
                                                            _loc5_ = §§pop();
                                                            if(_loc13_ || Boolean(_loc2_))
                                                            {
                                                            }
                                                            §§goto(addr698);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr485);
                                                         }
                                                      }
                                                      §§goto(addr737);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr393);
                                                   }
                                                }
                                                §§goto(addr707);
                                             }
                                             else
                                             {
                                                §§goto(addr422);
                                             }
                                          }
                                          addr263:
                                          §§goto(addr324);
                                       }
                                       else
                                       {
                                          §§push(_loc7_.configSpecialization);
                                          if(!_loc14_)
                                          {
                                             §§push(§§pop().slotMaxValue);
                                             if(_loc13_ || Boolean(_loc2_))
                                             {
                                                §§push(§§pop());
                                                if(!_loc14_)
                                                {
                                                   _loc5_ = §§pop();
                                                   if(!(_loc14_ && Boolean(_loc3_)))
                                                   {
                                                      §§goto(addr263);
                                                   }
                                                   §§goto(addr774);
                                                }
                                                §§goto(addr745);
                                             }
                                             §§goto(addr701);
                                          }
                                          else
                                          {
                                             §§goto(addr305);
                                          }
                                       }
                                       §§goto(addr598);
                                    }
                                    §§goto(addr838);
                                 }
                                 §§goto(addr847);
                              }
                           }
                           §§goto(addr614);
                           §§push(_loc7_.configSpecialization);
                        }
                        var _loc11_:* = §§pop();
                        if(_loc13_ || Boolean(_loc2_))
                        {
                           §§push(ServerTagConstants.FIRE_DEPARTMENT);
                           if(!_loc14_)
                           {
                              §§push(_loc11_);
                              if(!_loc14_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc14_ && Boolean(param1)))
                                    {
                                       §§push(0);
                                       if(_loc14_)
                                       {
                                          addr665:
                                       }
                                    }
                                    else
                                    {
                                       addr657:
                                       §§push(1);
                                       if(_loc13_ || Boolean(this))
                                       {
                                          §§goto(addr665);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.POLICE_DEPARTMENT);
                                    if(!_loc14_)
                                    {
                                       §§push(_loc11_);
                                       if(!(_loc14_ && Boolean(this)))
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc13_)
                                             {
                                                §§goto(addr657);
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerTagConstants.HOSPITAL);
                                          }
                                       }
                                    }
                                 }
                                 addr678:
                                 if(_loc13_)
                                 {
                                    §§goto(addr681);
                                 }
                                 §§goto(addr707);
                              }
                              addr669:
                              if(§§pop() !== §§pop())
                              {
                                 §§push(3);
                              }
                              §§goto(addr678);
                           }
                           §§goto(addr669);
                           §§push(_loc11_);
                        }
                        §§push(2);
                        if(_loc14_)
                        {
                        }
                        §§goto(addr678);
                     }
                     §§push(_loc3_);
                     if(_loc13_ || Boolean(param1))
                     {
                        §§goto(addr519);
                     }
                     §§goto(addr701);
                  }
                  §§goto(addr848);
               }
               §§push(param1.requiredPoliceGrade);
               if(_loc13_ || Boolean(this))
               {
                  §§goto(addr566);
               }
               else
               {
                  §§goto(addr598);
               }
            }
            §§goto(addr77);
            §§push(0);
         }
         if(!(_loc14_ && Boolean(_loc2_)))
         {
            param1.currentSuccessPoints = _loc2_;
         }
         return Math.round(_loc2_ / (param1.maxSuccessPoints / 100));
      }
      
      private function calculateMaxSuccess(param1:EmergencyInfoVo) : Number
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc6_:EmergencyRequirementDTO = null;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         loop0:
         for each(_loc6_ in param1.emergencyDTO.config.emergencyRequirements)
         {
            if(!(_loc10_ && Boolean(param1)))
            {
               §§push(_loc2_);
               if(!_loc10_)
               {
                  §§push(_loc6_.configSpecialization);
                  if(!_loc10_)
                  {
                     §§push(§§pop().slotMaxValue);
                     if(!_loc10_)
                     {
                        §§push(§§pop() + §§pop());
                        if(!_loc10_)
                        {
                           §§push(§§pop());
                           if(_loc11_ || Boolean(_loc2_))
                           {
                              _loc2_ = §§pop();
                              if(_loc11_)
                              {
                                 var _loc9_:* = _loc6_.configSpecialization.department;
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    §§push(ServerTagConstants.FIRE_DEPARTMENT);
                                    if(_loc11_ || Boolean(_loc3_))
                                    {
                                       §§push(_loc9_);
                                       if(!(_loc10_ && Boolean(_loc3_)))
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!_loc10_)
                                             {
                                                §§push(0);
                                                if(!_loc11_)
                                                {
                                                   addr240:
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerTagConstants.POLICE_DEPARTMENT);
                                             if(_loc11_)
                                             {
                                                §§push(_loc9_);
                                                if(_loc11_)
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc11_ || Boolean(param1))
                                                      {
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ServerTagConstants.HOSPITAL);
                                                   }
                                                   addr245:
                                                   §§push(2);
                                                   if(_loc11_ || Boolean(_loc2_))
                                                   {
                                                   }
                                                }
                                             }
                                          }
                                          addr258:
                                          if(!_loc10_)
                                          {
                                             loop1:
                                             while(true)
                                             {
                                                switch(§§pop())
                                                {
                                                   case 0:
                                                      §§push(param1.currentFireGrade);
                                                      if(_loc11_ || Boolean(_loc2_))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc11_)
                                                         {
                                                            _loc4_ = §§pop();
                                                            if(!(_loc10_ && Boolean(this)))
                                                            {
                                                               §§push(param1.requiredFireGrade);
                                                               if(_loc11_ || Boolean(param1))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc11_)
                                                                  {
                                                                     _loc5_ = §§pop();
                                                                     if(!_loc10_)
                                                                     {
                                                                        break loop1;
                                                                     }
                                                                     addr405:
                                                                     continue loop0;
                                                                  }
                                                               }
                                                               addr176:
                                                               _loc5_ = §§pop();
                                                               if(_loc10_ && Boolean(_loc2_))
                                                               {
                                                               }
                                                               §§push(_loc3_);
                                                               if(_loc11_ || Boolean(_loc3_))
                                                               {
                                                                  addr518:
                                                                  §§push(_loc6_.configSpecialization);
                                                                  if(_loc11_ || Boolean(param1))
                                                                  {
                                                                     §§push(§§pop().slotMaxValue);
                                                                     if(!(_loc10_ && Boolean(this)))
                                                                     {
                                                                        addr466:
                                                                        §§push(0.5);
                                                                        if(_loc11_ || Boolean(_loc2_))
                                                                        {
                                                                           addr474:
                                                                           §§push(§§pop() * §§pop());
                                                                           if(!(_loc10_ && Boolean(_loc3_)))
                                                                           {
                                                                              §§push(§§pop() + §§pop());
                                                                              if(!_loc10_)
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(_loc11_ || Boolean(param1))
                                                                                 {
                                                                                    _loc3_ = §§pop();
                                                                                    if(_loc11_ || Boolean(_loc2_))
                                                                                    {
                                                                                       addr501:
                                                                                    }
                                                                                    continue loop0;
                                                                                 }
                                                                              }
                                                                              addr507:
                                                                              §§push(2);
                                                                              if(_loc11_)
                                                                              {
                                                                                 addr510:
                                                                                 if(§§pop() != §§pop())
                                                                                 {
                                                                                    continue loop0;
                                                                                 }
                                                                                 if(_loc10_)
                                                                                 {
                                                                                    continue loop0;
                                                                                 }
                                                                                 §§push(_loc3_);
                                                                                 if(_loc11_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr521:
                                                                           §§push(§§pop() + §§pop());
                                                                           if(_loc10_)
                                                                           {
                                                                           }
                                                                           _loc3_ = §§pop();
                                                                           continue loop0;
                                                                        }
                                                                        addr520:
                                                                        §§goto(addr521);
                                                                        §§push(§§pop() * §§pop());
                                                                     }
                                                                  }
                                                                  §§push(§§pop().slotMaxValue);
                                                               }
                                                               §§goto(addr518);
                                                               §§push(_loc6_.configSpecialization);
                                                            }
                                                            break loop1;
                                                         }
                                                         continue;
                                                      }
                                                      addr158:
                                                      §§push(§§pop());
                                                      if(_loc11_ || Boolean(_loc3_))
                                                      {
                                                         break;
                                                      }
                                                      addr524:
                                                      §§goto(addr521);
                                                      §§push(§§pop());
                                                   case 1:
                                                      §§push(param1.currentPoliceGrade);
                                                      if(!(_loc11_ || Boolean(this)))
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§pop());
                                                      if(_loc11_)
                                                      {
                                                         _loc4_ = §§pop();
                                                         if(!(_loc10_ && Boolean(param1)))
                                                         {
                                                            §§push(param1.requiredPoliceGrade);
                                                            if(!_loc10_)
                                                            {
                                                               §§push(§§pop());
                                                               if(!_loc11_)
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr176);
                                                            }
                                                            §§goto(addr501);
                                                         }
                                                         addr376:
                                                         §§push(_loc3_);
                                                         if(_loc10_)
                                                         {
                                                         }
                                                      }
                                                      _loc5_ = §§pop();
                                                      if(_loc11_ || Boolean(_loc2_))
                                                      {
                                                      }
                                                      §§goto(addr501);
                                                      break;
                                                   case 2:
                                                      §§push(param1.currentHospitalGrade);
                                                      if(!(_loc10_ && Boolean(_loc3_)))
                                                      {
                                                         §§goto(addr158);
                                                      }
                                                }
                                                _loc4_ = §§pop();
                                                if(!_loc11_)
                                                {
                                                   continue loop0;
                                                }
                                                §§push(param1.requiredHospitalGrade);
                                                if(_loc11_)
                                                {
                                                   §§push(§§pop());
                                                   if(_loc11_)
                                                   {
                                                      §§goto(addr176);
                                                   }
                                                   addr349:
                                                   §§push(_loc4_);
                                                   if(!(_loc10_ && Boolean(_loc2_)))
                                                   {
                                                      addr357:
                                                      §§push(§§pop() - §§pop());
                                                      if(_loc11_)
                                                      {
                                                         §§push(0);
                                                         if(_loc11_ || Boolean(this))
                                                         {
                                                            if(§§pop() <= §§pop())
                                                            {
                                                               if(_loc10_ && Boolean(this))
                                                               {
                                                                  continue loop0;
                                                               }
                                                               §§goto(addr376);
                                                            }
                                                            else
                                                            {
                                                               §§push(_loc5_);
                                                               if(_loc10_ && Boolean(param1))
                                                               {
                                                               }
                                                            }
                                                            addr503:
                                                            §§push(_loc4_);
                                                         }
                                                      }
                                                   }
                                                   §§push(§§pop() - §§pop());
                                                   if(_loc11_)
                                                   {
                                                      §§goto(addr507);
                                                   }
                                                   §§goto(addr524);
                                                }
                                             }
                                             addr264:
                                             §§push(_loc4_);
                                             if(_loc11_ || Boolean(this))
                                             {
                                                §§push(0);
                                                if(!_loc10_)
                                                {
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(!_loc10_)
                                                      {
                                                         §§push(_loc3_);
                                                         if(_loc11_ || Boolean(param1))
                                                         {
                                                            §§push(_loc6_.configSpecialization);
                                                            if(_loc11_ || Boolean(param1))
                                                            {
                                                            }
                                                            §§goto(addr518);
                                                         }
                                                      }
                                                      §§goto(addr405);
                                                   }
                                                   else
                                                   {
                                                      §§push(_loc5_);
                                                      if(_loc11_)
                                                      {
                                                         §§goto(addr349);
                                                      }
                                                   }
                                                   §§goto(addr349);
                                                }
                                                §§goto(addr357);
                                             }
                                             §§goto(addr503);
                                          }
                                          §§push(_loc4_);
                                          if(_loc11_ || Boolean(this))
                                          {
                                             §§push(§§pop() - §§pop());
                                             if(!(_loc10_ && Boolean(_loc2_)))
                                             {
                                                addr430:
                                                §§push(1);
                                                if(!_loc10_)
                                                {
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(!(_loc11_ || Boolean(param1)))
                                                      {
                                                         continue;
                                                      }
                                                      §§goto(addr176);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr503);
                                                      §§push(_loc5_);
                                                   }
                                                   §§goto(addr524);
                                                }
                                             }
                                             §§goto(addr176);
                                          }
                                          §§goto(addr349);
                                       }
                                       addr244:
                                       if(§§pop() === §§pop())
                                       {
                                          §§goto(addr245);
                                       }
                                       else
                                       {
                                          §§push(3);
                                       }
                                       §§goto(addr258);
                                    }
                                    §§goto(addr244);
                                    §§push(_loc9_);
                                 }
                                 §§push(1);
                                 if(!_loc10_)
                                 {
                                    §§goto(addr240);
                                 }
                                 §§goto(addr258);
                              }
                              addr345:
                              continue;
                           }
                           addr399:
                           §§push(§§pop());
                           if(_loc11_)
                           {
                              _loc3_ = §§pop();
                              if(!_loc10_)
                              {
                                 §§goto(addr405);
                              }
                              else
                              {
                                 §§goto(addr176);
                              }
                           }
                           else
                           {
                              §§goto(addr430);
                           }
                        }
                        addr337:
                        _loc3_ = §§pop();
                        if(!(_loc10_ && Boolean(this)))
                        {
                           §§goto(addr345);
                        }
                        else
                        {
                           §§goto(addr405);
                        }
                     }
                     §§goto(addr520);
                     §§push(0.25);
                  }
                  §§push(§§pop().slotMaxValue);
                  if(_loc11_ || Boolean(this))
                  {
                     §§push(0.1);
                     if(_loc11_ || Boolean(this))
                     {
                        §§push(§§pop() * §§pop());
                        if(!(_loc10_ && Boolean(this)))
                        {
                           §§push(§§pop() + §§pop());
                           if(!_loc10_)
                           {
                              §§push(§§pop());
                              if(_loc11_ || Boolean(_loc3_))
                              {
                                 §§goto(addr337);
                              }
                              else
                              {
                                 §§goto(addr507);
                              }
                           }
                           §§goto(addr524);
                        }
                     }
                     else
                     {
                        §§goto(addr474);
                     }
                     §§goto(addr474);
                  }
                  §§goto(addr510);
               }
               §§push(_loc6_.configSpecialization);
               if(_loc11_)
               {
                  §§push(§§pop().slotMaxValue);
                  if(_loc11_ || Boolean(_loc2_))
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc11_ || Boolean(_loc3_))
                     {
                        §§goto(addr399);
                     }
                     §§goto(addr518);
                  }
                  §§goto(addr466);
               }
               §§goto(addr518);
            }
            §§goto(addr264);
         }
         if(!_loc10_)
         {
            param1.maxSuccessPoints = _loc2_;
            if(!(_loc10_ && Boolean(_loc3_)))
            {
               param1.maxPossibleSuccessPoints = _loc3_;
            }
         }
         return Math.round(_loc3_ / (_loc2_ / 100));
      }
      
      private function getRequiredSecurityGrade(param1:EmergencyDTO, param2:String) : int
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:DepartmentRequirementDTO = null;
         for each(_loc3_ in param1.config.departmentRequirements)
         {
            if(_loc7_ || Boolean(this))
            {
               if(_loc3_.departmentType == param2)
               {
                  if(!_loc6_)
                  {
                     return _loc3_.emergencyCode;
                  }
               }
            }
         }
         return 0;
      }
      
      private function calculateCurrentCoinAmount(param1:EmergencyInfoVo) : int
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc3_:int = 0;
         if(!_loc5_)
         {
            §§push(param1.efficiencyPoints);
            if(_loc4_)
            {
               addr61:
               if(§§pop() == 0)
               {
                  if(_loc5_)
                  {
                  }
                  §§goto(addr104);
               }
               else
               {
                  §§push(param1.efficiencyPoints);
               }
               while(_loc3_ < param1.rewardAmountThresholds.length)
               {
                  if(param1.efficiencyPoints >= param1.rewardAmountThresholds[_loc3_].threshold)
                  {
                     if(_loc5_ && Boolean(this))
                     {
                        break;
                     }
                     _loc2_ = param1.rewardAmountThresholds[_loc3_];
                  }
                  _loc3_++;
                  if(!(_loc4_ || Boolean(_loc3_)))
                  {
                     break;
                  }
               }
               §§goto(addr104);
            }
            if(§§pop() >= param1.efficiencyMaxPoints)
            {
               if(!_loc5_)
               {
                  _loc2_ = param1.rewardAmountThresholds[param1.rewardAmountThresholds.length - 1];
               }
               §§goto(addr104);
            }
            else
            {
               _loc3_ = 0;
            }
            §§goto(addr61);
         }
         _loc2_ = param1.rewardAmountThresholds[0];
         addr104:
         if(_loc2_)
         {
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               return _loc2_.value;
            }
         }
         return 0;
      }
      
      private function calculateCurrentReward(param1:EmergencyInfoVo) : ConfigGoodDTO
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc3_:int = 0;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            §§push(param1.luckPoints);
            if(_loc4_)
            {
               addr71:
               if(§§pop() == 0)
               {
                  if(_loc4_)
                  {
                     _loc2_ = param1.rewardTypeThresholds[0];
                  }
                  §§goto(addr114);
               }
               else
               {
                  §§push(param1.luckPoints);
               }
               while(_loc3_ < param1.rewardTypeThresholds.length)
               {
                  if(param1.luckPoints >= param1.rewardTypeThresholds[_loc3_].threshold)
                  {
                     if(!(_loc4_ || Boolean(param1)))
                     {
                        continue;
                     }
                     _loc2_ = param1.rewardTypeThresholds[_loc3_];
                  }
                  _loc3_++;
                  if(!(_loc4_ || Boolean(_loc3_)))
                  {
                     break;
                  }
               }
               §§goto(addr114);
            }
            if(§§pop() > param1.luckMaxPoints)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               §§goto(addr114);
            }
            else
            {
               _loc3_ = 0;
            }
            §§goto(addr71);
         }
         _loc2_ = param1.rewardTypeThresholds[param1.rewardTypeThresholds.length - 1];
         addr114:
         if(_loc2_)
         {
            if(!_loc5_)
            {
               return this._configProxy.config.goods[_loc2_.value];
            }
         }
         return null;
      }
      
      private function updateEmergencyAfterSlotChange(param1:EmergencyInfoVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            param1.possibleProfessionals = this.getAvailableProfessionals(param1);
            if(!_loc2_)
            {
               param1.currentSuccessPercent = this.calculateCurrentSuccess(param1);
               if(_loc2_)
               {
               }
               §§goto(addr123);
            }
            param1.currentRewardAmount = this.calculateCurrentCoinAmount(param1);
            §§goto(addr91);
         }
         param1.efficiencyPercent = this.calculateAttributes(param1,ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY);
         if(!(_loc2_ && Boolean(param1)))
         {
            param1.luckPercent = this.calculateAttributes(param1,ServerProfessionalConstants.ATTRIBUTE_LUCK);
            if(!_loc2_)
            {
               param1.goofyPercent = this.calculateAttributes(param1,ServerProfessionalConstants.ATTRIBUTE_GOOFINESS);
               if(_loc2_ && Boolean(param1))
               {
               }
               §§goto(addr115);
            }
            param1.currentReward = this.calculateCurrentReward(param1);
            if(_loc3_ || Boolean(this))
            {
               addr91:
               if(_loc3_)
               {
                  addr105:
                  this._emergencyDictionary[param1.billboardObjVo.buildingDTO.id] = param1;
                  if(_loc3_)
                  {
                     addr115:
                     sendNotification(ApplicationNotificationConstants.EMERGENCY_VALUES_CHANGED,param1.billboardObjVo.buildingDTO.id);
                  }
               }
               addr123:
               return;
            }
            §§goto(addr115);
         }
         §§goto(addr105);
      }
   }
}

