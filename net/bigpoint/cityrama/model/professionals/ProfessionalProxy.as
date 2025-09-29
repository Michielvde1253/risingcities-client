package net.bigpoint.cityrama.model.professionals
{
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalSpecializationDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ProfessionalProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "ProfessionalProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || ProfessionalProxy)
      {
         NAME = "ProfessionalProxy";
      }
      
      private var _playfieldObjProxy:PlayfieldObjectsProxy;
      
      private var _configProxy:GameConfigProxy;
      
      public function ProfessionalProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
            if(!_loc3_)
            {
               this._playfieldObjProxy = PlayfieldObjectsProxy(facade.retrieveProxy(PlayfieldObjectsProxy.NAME));
               if(_loc4_)
               {
               }
               §§goto(addr47);
            }
         }
         this._configProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
         addr47:
      }
      
      public function get allProfessionals() : Vector.<ProfessionalDTO>
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:AcademyFieldObject = null;
         var _loc3_:ProfessionalDTO = null;
         var _loc1_:Vector.<ProfessionalDTO> = this.allAvailableProfessionals;
         for each(_loc2_ in this._playfieldObjProxy.getAcademyList())
         {
            if(!_loc8_)
            {
               var _loc6_:int = 0;
               if(_loc9_)
               {
                  for each(_loc3_ in _loc2_.academyFieldObjectVo.buildingDTO.professionals)
                  {
                     if(!_loc8_)
                     {
                        _loc1_.push(_loc3_);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function get allAvailableProfessionals() : Vector.<ProfessionalDTO>
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Vector.<InfrastructureBuildingFieldObject> = new Vector.<InfrastructureBuildingFieldObject>();
         if(!_loc3_)
         {
            §§push(this._playfieldObjProxy);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(ServerTagConstants.FIRE_DEPARTMENT);
               if(!(_loc3_ && _loc3_))
               {
                  if(§§pop().getInfrastructureBuildingByDepartmentTag(§§pop()).length)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.push(this._playfieldObjProxy.getInfrastructureBuildingByDepartmentTag(ServerTagConstants.FIRE_DEPARTMENT)[0]);
                        if(_loc2_)
                        {
                        }
                        §§goto(addr126);
                     }
                  }
                  §§push(this._playfieldObjProxy);
                  if(_loc2_)
                  {
                     §§push(ServerTagConstants.HOSPITAL);
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr107);
                  }
               }
               if(§§pop().getInfrastructureBuildingByDepartmentTag(§§pop()).length)
               {
                  if(_loc2_)
                  {
                     _loc1_.push(this._playfieldObjProxy.getInfrastructureBuildingByDepartmentTag(ServerTagConstants.HOSPITAL)[0]);
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr117);
               }
            }
            addr98:
            addr107:
            if(§§pop().getInfrastructureBuildingByDepartmentTag(§§pop()).length)
            {
               if(!(_loc3_ && _loc3_))
               {
                  addr117:
                  _loc1_.push(this._playfieldObjProxy.getInfrastructureBuildingByDepartmentTag(ServerTagConstants.POLICE_DEPARTMENT)[0]);
               }
            }
            addr126:
            return this.fillProfs(_loc1_);
            §§push(ServerTagConstants.POLICE_DEPARTMENT);
         }
         §§goto(addr98);
         §§push(this._playfieldObjProxy);
      }
      
      public function getProfessionalsByDepartment(param1:String) : Vector.<ProfessionalDTO>
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Vector.<InfrastructureBuildingFieldObject> = new Vector.<InfrastructureBuildingFieldObject>();
         if(_loc4_ || Boolean(this))
         {
            _loc2_.push(this._playfieldObjProxy.getInfrastructureBuildingByDepartmentTag(param1)[0]);
         }
         return this.fillProfs(_loc2_);
      }
      
      private function fillProfs(param1:Vector.<InfrastructureBuildingFieldObject>) : Vector.<ProfessionalDTO>
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:InfrastructureBuildingFieldObject = null;
         var _loc4_:ProfessionalDTO = null;
         var _loc2_:Vector.<ProfessionalDTO> = new Vector.<ProfessionalDTO>();
         for each(_loc3_ in param1)
         {
            if(!_loc9_)
            {
               §§push(Boolean(_loc3_));
               if(_loc10_)
               {
                  if(§§pop())
                  {
                     if(_loc10_)
                     {
                     }
                  }
                  addr64:
                  if(§§pop())
                  {
                     if(_loc10_ || Boolean(this))
                     {
                        addr72:
                        var _loc7_:int = 0;
                        if(!_loc9_)
                        {
                           for each(_loc4_ in _loc3_.billboardObjectVo.buildingDTO.professionals)
                           {
                              if(_loc10_ || Boolean(_loc3_))
                              {
                                 _loc2_.push(_loc4_);
                              }
                           }
                        }
                     }
                  }
                  continue;
               }
               §§pop();
               if(_loc9_)
               {
               }
               §§goto(addr72);
            }
            §§goto(addr64);
            §§push(Boolean(_loc3_.billboardObjectVo.buildingDTO.professionals.length));
         }
         return _loc2_;
      }
      
      public function getProfessionalSlotsForDepartment(param1:String) : Vector.<ConfigProfessionalSpecializationDTO>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ConfigProfessionalSpecializationDTO = null;
         var _loc2_:Vector.<ConfigProfessionalSpecializationDTO> = new Vector.<ConfigProfessionalSpecializationDTO>();
         for each(_loc3_ in this._configProxy.config.professionalSpecializations)
         {
            if(!(_loc6_ && Boolean(this)))
            {
               if(_loc3_.department != param1)
               {
                  continue;
               }
               if(!(_loc7_ || Boolean(_loc3_)))
               {
                  continue;
               }
            }
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public function createTESTProForFireDep() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:Number = NaN;
         var _loc3_:ServerCommunicationProxy = null;
         var _loc4_:Object = null;
         var _loc5_:MessageVo = null;
         var _loc1_:InfrastructureBuildingFieldObject = this._playfieldObjProxy.getInfrastructureBuildingByDepartmentTag(ServerTagConstants.FIRE_DEPARTMENT)[0];
         if(!(_loc6_ && Boolean(_loc1_)))
         {
            if(_loc1_)
            {
               if(!_loc6_)
               {
                  _loc2_ = _loc1_.billboardObjectVo.buildingDTO.id;
               }
            }
            §§goto(addr97);
         }
         _loc3_ = ServerCommunicationProxy(facade.retrieveProxy(ServerCommunicationProxy.NAME));
         _loc4_ = new Object();
         _loc4_.bid = _loc2_;
         _loc5_ = _loc3_.createMessage(_loc4_,ServerMessageConstants.PROFESSIONAL_CREATE);
         if(_loc7_ || Boolean(_loc3_))
         {
            _loc3_.sendMessage(_loc5_);
         }
         addr97:
      }
      
      public function deleteTESTProFromFireDep() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:Number = NaN;
         var _loc3_:ServerCommunicationProxy = null;
         var _loc4_:Object = null;
         var _loc5_:MessageVo = null;
         var _loc1_:InfrastructureBuildingFieldObject = this._playfieldObjProxy.getInfrastructureBuildingByDepartmentTag(ServerTagConstants.FIRE_DEPARTMENT)[0];
         if(_loc6_ || Boolean(_loc2_))
         {
            if(_loc1_)
            {
               if(_loc6_)
               {
                  if(_loc1_.billboardObjectVo.buildingDTO.professionals.length)
                  {
                     if(_loc7_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc2_ = _loc1_.billboardObjectVo.buildingDTO.professionals[0].id;
            }
            §§goto(addr107);
         }
         _loc3_ = ServerCommunicationProxy(facade.retrieveProxy(ServerCommunicationProxy.NAME));
         _loc4_ = new Object();
         _loc4_.pid = _loc2_;
         _loc5_ = _loc3_.createMessage(_loc4_,ServerMessageConstants.PROFESSIONAL_DISMISS);
         if(!_loc7_)
         {
            _loc3_.sendMessage(_loc5_);
         }
         addr107:
      }
      
      public function getAttributePointsByType(param1:ProfessionalDTO, param2:String) : Number
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ProfessionalAttributeDTO = null;
         for each(_loc3_ in param1.attributes)
         {
            if(_loc6_ || Boolean(_loc3_))
            {
               if(_loc3_.config.attributeType == param2)
               {
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     return _loc3_.attributePoints;
                  }
               }
            }
         }
         return 0;
      }
      
      public function getProfessionalById(param1:Number) : ProfessionalDTO
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ProfessionalDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.allProfessionals;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc5_)
               {
                  break;
               }
               if(_loc2_.id == param1)
               {
                  if(_loc5_ || Boolean(this))
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return _loc2_;
      }
      
      public function getAttributeScalarByType(param1:ProfessionalDTO, param2:String) : Number
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ProfessionalAttributeDTO = null;
         for each(_loc3_ in param1.attributes)
         {
            if(!_loc6_)
            {
               if(_loc3_.config.attributeType == param2)
               {
                  if(_loc7_)
                  {
                     return _loc3_.attributePoints / _loc3_.config.maxCap;
                  }
               }
            }
         }
         return 0;
      }
   }
}

