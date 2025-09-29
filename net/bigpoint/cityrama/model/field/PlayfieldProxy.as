package net.bigpoint.cityrama.model.field
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.controller.error.ErrorHandlingCommand;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructureVO;
   import net.bigpoint.cityrama.model.field.interfaces.IImprovable;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BoulderObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BridgeFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.PlayfieldSwitchFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.VoComposer;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.preloader.FilePreloadServiceProxy;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.server.vo.server.BoulderVo;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionShapeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionShapePointDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldTypeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.DecorationVo;
   import net.bigpoint.cityrama.model.server.vo.server.GroundDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ImprovementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayfieldDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.factory.ServerTagToClassSelector;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.util.Polygon;
   import net.bigpoint.util.RandomUtilities;
   import net.bigpoint.util.VectorUtilities;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PlayfieldProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "ConfigPlayfieldProxy";
      
      public static const TILESIZE:Number = 36;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         NAME = "ConfigPlayfieldProxy";
         if(_loc2_)
         {
            TILESIZE = 36;
            if(_loc2_ || PlayfieldProxy)
            {
            }
         }
         §§goto(addr46);
      }
      
      public static const NO_TYPE_OF_GROUND:String = "NO_TYPE_OF_GROUND";
      
      addr46:
      
      private var _configProxy:GameConfigProxy;
      
      private var _globalBalanceProxy:GlobalBalanceProxy;
      
      private var _filePreloadProxy:FilePreloadServiceProxy;
      
      private var _questProxy:QuestProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _pObjP:PlayfieldObjectsProxy;
      
      private var _fP:FeatureProxy;
      
      private var _playfieldDTO:PlayfieldDTO;
      
      private var _type:ConfigPlayfieldTypeDTO;
      
      private var _fieldSize:Point;
      
      private var _tileSize:Number;
      
      private var _defaultPlayfieldID:int;
      
      private var _mouse2dPoint:Point;
      
      private var _energyConsumed:Number;
      
      private var _energyProduced:Number;
      
      private var _happynessConsumed:Number;
      
      private var _happynessProduced:Number;
      
      public function PlayfieldProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            this._mouse2dPoint = new Point();
            if(_loc3_)
            {
            }
            this._globalBalanceProxy = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
            §§goto(addr43);
         }
         super(param1,param2);
         if(_loc4_)
         {
            this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
            if(_loc4_)
            {
               §§goto(addr43);
            }
            addr43:
            if(!_loc3_)
            {
               this._filePreloadProxy = FilePreloadServiceProxy(facade.retrieveProxy(FilePreloadServiceProxy.NAME));
               if(_loc4_ || Boolean(param2))
               {
               }
               §§goto(addr117);
            }
            §§goto(addr75);
         }
         addr75:
         this._timerProxy = TimerProxy(facade.retrieveProxy(TimerProxy.NAME));
         if(_loc4_)
         {
            this._questProxy = facade.retrieveProxy(QuestProxy.NAME) as QuestProxy;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr117);
         }
         this._fP = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         if(_loc4_)
         {
            §§goto(addr117);
         }
         addr117:
         this._tileSize = TILESIZE;
      }
      
      private function get featureProxy() : FeatureProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._fP);
            if(_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
               addr44:
               §§push(this._fP);
            }
            return §§pop();
         }
         this._fP = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         §§goto(addr44);
      }
      
      public function get energyConsumed() : Number
      {
         return this._energyConsumed;
      }
      
      public function get energyProduced() : Number
      {
         return this._energyProduced;
      }
      
      public function set energyConsumed(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._energyConsumed = param1;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr29);
         }
         sendNotification(ApplicationNotificationConstants.ENERGY_CONSUMED_CHANGED);
         addr29:
      }
      
      public function set energyProduced(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._energyProduced = param1;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr41);
         }
         sendNotification(ApplicationNotificationConstants.ENERGY_PRODUCED_CHANGED);
         addr41:
      }
      
      public function get happynessConsumed() : Number
      {
         return this._happynessConsumed;
      }
      
      public function set happynessConsumed(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._happynessConsumed = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr40);
         }
         sendNotification(ApplicationNotificationConstants.HAPPYNESS_CONSUMED_CHANGED);
         if(_loc2_)
         {
            this.updateShops();
         }
         addr40:
      }
      
      public function get happynessProduced() : Number
      {
         return this._happynessProduced;
      }
      
      public function set happynessProduced(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._happynessProduced = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr48);
         }
         sendNotification(ApplicationNotificationConstants.HAPPYNESS_PRODUCED_CHANGED);
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr48);
         }
         addr48:
         this.updateShops();
      }
      
      public function set defaultPlayfieldID(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._defaultPlayfieldID = param1;
         }
      }
      
      public function get type() : ConfigPlayfieldTypeDTO
      {
         return this._type;
      }
      
      public function set type(param1:ConfigPlayfieldTypeDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._type = param1;
         }
      }
      
      public function get fieldSize() : Point
      {
         return this._fieldSize;
      }
      
      public function get tileSize() : Number
      {
         return this._tileSize;
      }
      
      public function get config() : ConfigPlayfieldDTO
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.playfieldDTO);
            if(!_loc1_)
            {
               if(§§pop())
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(this.playfieldDTO);
                  }
               }
            }
            return §§pop().config;
         }
         return null;
      }
      
      private function setFieldSizeByConfig(param1:ConfigPlayfieldDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(param1)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr51);
         }
         this._fieldSize = new Point(param1.maxX * this._tileSize,param1.maxY * this._tileSize);
         addr51:
      }
      
      public function get playfieldDTO() : PlayfieldDTO
      {
         return this._playfieldDTO;
      }
      
      public function set playfieldDTO(param1:PlayfieldDTO) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(RandomUtilities.isEqual(param1,this._playfieldDTO));
            if(!_loc4_)
            {
               if(!§§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(this._playfieldDTO == null);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(!§§pop());
                        if(_loc3_)
                        {
                           _loc2_ = §§pop();
                           if(_loc3_ || Boolean(this))
                           {
                              this._playfieldDTO = param1;
                              if(_loc4_)
                              {
                              }
                              addr101:
                              sendNotification(ApplicationNotificationConstants.FIELD_DATA_CHANGED);
                           }
                           this.setFieldSizeByConfig(this._playfieldDTO.config);
                           if(_loc3_ || Boolean(this))
                           {
                           }
                           addr97:
                           §§push(_loc2_);
                        }
                     }
                  }
                  this.defaultPlayfieldID = this._playfieldDTO.id;
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr97);
                  }
                  §§goto(addr101);
               }
            }
            if(§§pop())
            {
               if(!_loc4_)
               {
                  §§goto(addr101);
               }
            }
         }
      }
      
      public function get mouse2dPoint() : Point
      {
         return this._mouse2dPoint;
      }
      
      public function get mouseMatrixPoint() : Point
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Point = this._mouse2dPoint.clone();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.x = Math.floor(_loc1_.x / this.tileSize);
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr65);
         }
         _loc1_.y = Math.floor(_loc1_.y / this.tileSize);
         addr65:
         return _loc1_;
      }
      
      public function set mouse2dPoint(param1:Point) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(param1.x == this._mouse2dPoint.x);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§pop();
                     §§goto(addr91);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            this._mouse2dPoint = param1;
            if(_loc3_ || _loc2_)
            {
               sendNotification(ApplicationNotificationConstants.FIELD_MOUSE_MOVE);
            }
            addr91:
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(param1.y == this._mouse2dPoint.y);
            }
            return;
         }
      }
      
      public function get aquiredPlayFieldSize() : Rectangle
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rectangle = new Rectangle();
         if(_loc2_)
         {
            _loc1_.width = this.playfieldDTO.sizeX;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.height = this.playfieldDTO.sizeY;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.x = this.playfieldDTO.startX;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr69);
         }
         _loc1_.y = this.playfieldDTO.startY;
         addr69:
         return _loc1_;
      }
      
      public function get maxPlayFieldSize() : Rectangle
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rectangle = new Rectangle();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = this.config.maxX;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr75);
         }
         _loc1_.height = this.config.maxY;
         if(_loc3_)
         {
            _loc1_.x = 0;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr75);
         }
         _loc1_.y = HorizionSettingsVo.playfieldYOffset(this.config.id);
         addr75:
         return _loc1_;
      }
      
      public function get maxUsablePlayfieldSize() : Rectangle
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rectangle = new Rectangle();
         if(_loc3_)
         {
            _loc1_.x = 0;
            if(_loc2_ && Boolean(this))
            {
            }
            addr68:
            _loc1_.height = this.config.maxY - _loc1_.y;
            §§goto(addr76);
         }
         _loc1_.y = HorizionSettingsVo.playfieldYOffset(this.config.id);
         if(_loc3_)
         {
            _loc1_.width = this.config.maxX - _loc1_.x;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      public function checkIfRectIsInUsablePlayfieldSize(param1:Rectangle) : Boolean
      {
         return this.maxUsablePlayfieldSize.containsRect(param1);
      }
      
      public function updateShops() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:ShopFieldObject = null;
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            if(this.playfieldObjProxy != null)
            {
            }
            §§goto(addr83);
         }
         var _loc3_:* = this.playfieldObjProxy.needShopList;
         for each(_loc1_ in _loc3_)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               _loc1_.shopFieldObjectVo.globalMoodModifier = this._globalBalanceProxy.happinessOutputModifier;
               if(!(_loc4_ || _loc3_))
               {
                  continue;
               }
            }
            (_loc1_ as BillboardObject).invalidateIconStateManager();
         }
         addr83:
      }
      
      private function get playfieldObjProxy() : PlayfieldObjectsProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._pObjP);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr39:
               §§push(this._pObjP);
            }
            return §§pop();
         }
         this._pObjP = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         §§goto(addr39);
      }
      
      public function generateBuildings(param1:BuildingDTO) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc5_:Vector.<ImprovementVo> = null;
         var _loc6_:ImprovementDTO = null;
         var _loc7_:SecurityMatrixProxy = null;
         var _loc2_:ConfigPlayfieldItemDTO = this._configProxy.getConfigPlayfieldItemById(param1.configId);
         var _loc3_:Cuboid = new Cuboid(param1.posX,param1.posY,VectorUtilities.getMinValue(_loc2_.zLevels),_loc2_.sizeX,_loc2_.sizeY,_loc2_.zLevels.length);
         var _loc4_:BillboardObjectVo = BillboardObjectVo(ServerTagToClassSelector.getFieldObjectVoClassByTags(_loc2_,_loc3_,this._timerProxy,this._configProxy,this));
         §§push(_loc4_ is ProductionFieldObjectVo);
         if(!(_loc11_ && Boolean(this)))
         {
            if(§§pop())
            {
               if(!(_loc11_ && Boolean(_loc2_)))
               {
                  (_loc4_ as ProductionFieldObjectVo).currentEventLocaleId = this.eventProxy.currentRunningEventQuestLocaleId;
                  if(_loc10_)
                  {
                     (_loc4_ as ProductionFieldObjectVo).currentRunningEventGFXId = this.eventProxy.currentRunningEventQuestGfxId;
                     if(_loc11_)
                     {
                     }
                  }
                  addr108:
                  _loc5_ = new Vector.<ImprovementVo>();
                  for each(_loc6_ in param1.improvements)
                  {
                     if(_loc10_)
                     {
                        _loc5_.push(new ImprovementVo(_loc6_,this._configProxy.config.improvements[_loc6_.configId]));
                     }
                  }
                  if(!(_loc11_ && Boolean(_loc3_)))
                  {
                     (_loc4_ as IImprovable).currentImprovements = _loc5_;
                  }
                  addr157:
                  _loc4_.buildingDTO = param1;
                  if(_loc10_ || Boolean(param1))
                  {
                     PlayfieldObjectsProxy.addIconOffsets(_loc4_,this._filePreloadProxy);
                     if(_loc10_)
                     {
                     }
                     §§goto(addr192);
                  }
                  this.playfieldObjProxy.addGameObjectByData(_loc4_);
                  if(!(_loc11_ && Boolean(this)))
                  {
                     addr192:
                     if(_loc4_ is IEmergencyInfrastructureVO)
                     {
                        addr196:
                        _loc7_ = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
                        _loc7_.addObject(_loc4_ as IEmergencyInfrastructureVO);
                     }
                     return;
                  }
                  §§goto(addr196);
               }
            }
            §§push(_loc4_ is IImprovable);
         }
         if(§§pop())
         {
            §§goto(addr108);
         }
         §§goto(addr157);
      }
      
      private function get eventProxy() : EventProxy
      {
         return facade.retrieveProxy(EventProxy.NAME) as EventProxy;
      }
      
      public function generateDecorations(param1:DecorationVo) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc5_:SecurityMatrixProxy = null;
         var _loc2_:ConfigPlayfieldItemDTO = this._configProxy.getConfigPlayfieldItemById(param1.configId);
         var _loc3_:Cuboid = new Cuboid(param1.dto.posX,param1.dto.posY,VectorUtilities.getMinValue(_loc2_.zLevels),_loc2_.sizeX,_loc2_.sizeY,_loc2_.zLevels.length);
         var _loc4_:DecorationFieldObjectVo = DecorationFieldObjectVo(ServerTagToClassSelector.getFieldObjectVoClassByTags(_loc2_,_loc3_,this._timerProxy,this._configProxy,this));
         _loc4_.decorationVo = param1;
         if(!_loc6_)
         {
            PlayfieldObjectsProxy.addIconOffsets(_loc4_ as BillboardObjectVo,this._filePreloadProxy);
            if(_loc6_ && Boolean(param1))
            {
            }
            addr106:
            _loc5_ = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
            _loc5_.addObject(_loc4_ as IEmergencyInfrastructureVO);
            §§goto(addr119);
         }
         this.playfieldObjProxy.addGameObjectByData(_loc4_);
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            if(_loc4_ is IEmergencyInfrastructureVO)
            {
            }
            addr119:
            return;
         }
         §§goto(addr106);
      }
      
      public function generateBoulders(param1:BoulderVo) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:BoulderObjectVo = null;
         var _loc2_:ConfigPlayfieldItemDTO = this._configProxy.getConfigPlayfieldItemById(param1.configId);
         var _loc3_:Cuboid = new Cuboid(param1.posX,param1.posY,VectorUtilities.getMinValue(_loc2_.zLevels),_loc2_.sizeX,_loc2_.sizeY,_loc2_.zLevels.length);
         _loc4_ = new BoulderObjectVo(_loc2_);
         _loc4_.matrix3dCoordinates = _loc3_;
         _loc4_ = ConfigFactory.buildBoulderObjectVo(_loc4_);
         _loc4_.boulderVo = param1;
         if(_loc5_)
         {
            PlayfieldObjectsProxy.addIconOffsets(_loc4_ as BillboardObjectVo,this._filePreloadProxy);
            if(_loc5_ || Boolean(_loc2_))
            {
            }
            §§goto(addr92);
         }
         this.playfieldObjProxy.addGameObjectByData(_loc4_);
         addr92:
      }
      
      public function generateGrounds(param1:GroundDTO) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigPlayfieldItemDTO = this._configProxy.getConfigPlayfieldItemById(param1.configId);
         var _loc3_:Cuboid = new Cuboid(param1.posX,param1.posY,VectorUtilities.getMinValue(_loc2_.zLevels),_loc2_.sizeX,_loc2_.sizeY,1);
         var _loc4_:PlaneObjectVo = PlaneObjectVo(ServerTagToClassSelector.getFieldObjectVoClassByTags(_loc2_,_loc3_,this._timerProxy,this._configProxy,this));
         _loc4_.groundDTO = param1;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            this.playfieldObjProxy.addGameObjectByData(_loc4_);
         }
      }
      
      public function createBuidingDTOsForPlayfieldDTO(param1:Object) : Vector.<BuildingDTO>
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:BuildingDTO = null;
         var _loc4_:Object = null;
         var _loc2_:Vector.<BuildingDTO> = new Vector.<BuildingDTO>();
         for each(_loc4_ in param1)
         {
            _loc3_ = VoComposer.getBuildingVo(_loc4_,this._configProxy);
            if(!_loc8_)
            {
               if(!_loc3_.isCorrupt)
               {
                  if(_loc8_ && Boolean(_loc3_))
                  {
                     continue;
                  }
               }
               else
               {
                  facade.registerCommand(ApplicationNotificationConstants.ERROR_BUILDING_DTO_CORRUPT,ErrorHandlingCommand);
                  if(_loc8_)
                  {
                     continue;
                  }
               }
               addr83:
               sendNotification(ApplicationNotificationConstants.ERROR_BUILDING_DTO_CORRUPT,_loc3_);
               continue;
            }
            _loc2_.push(_loc3_);
            if(_loc7_)
            {
               continue;
            }
            §§goto(addr83);
         }
         return _loc2_;
      }
      
      public function createDecorationVosForPlayfieldDTO(param1:Object) : Vector.<DecorationVo>
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:DecorationVo = null;
         var _loc4_:Object = null;
         var _loc2_:Vector.<DecorationVo> = new Vector.<DecorationVo>();
         for each(_loc4_ in param1)
         {
            _loc3_ = VoComposer.getDecorationVo(_loc4_,this._configProxy);
            if(_loc7_ || Boolean(_loc3_))
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function createGroundVosForPlayfieldDTO(param1:Object) : Vector.<GroundDTO>
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:GroundDTO = null;
         var _loc4_:Object = null;
         var _loc2_:Vector.<GroundDTO> = new Vector.<GroundDTO>();
         for each(_loc4_ in param1)
         {
            _loc3_ = VoComposer.getGroundgVo(_loc4_,this._configProxy);
            if(!(_loc8_ && Boolean(_loc2_)))
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function getBridgeVo() : BridgeFieldObjectVo
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:BridgeFieldObjectVo = new BridgeFieldObjectVo();
         §§push(this.featureProxy.isFeatureEnabled(ServerFeatureConstants.COASTAL_PLAYFIELD_SWITCH));
         if(_loc6_ || Boolean(_loc3_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc6_)
         {
            §§push(_loc2_);
            if(_loc6_)
            {
               if(§§pop())
               {
                  if(_loc6_)
                  {
                  }
               }
               else
               {
                  §§push(this._questProxy.bridgeRepairQuestActive);
               }
               §§goto(addr74);
            }
            if(§§pop())
            {
               if(_loc6_ || _loc2_)
               {
                  _loc1_.state = PlayfieldSwitchFieldObjectVo.STATE_IN_PROGRESS;
                  if(_loc5_)
                  {
                  }
               }
               addr69:
            }
            else
            {
               _loc1_.state = PlayfieldSwitchFieldObjectVo.STATE_BLOCKED;
            }
            §§goto(addr74);
         }
         _loc1_.state = PlayfieldSwitchFieldObjectVo.STATE_DONE;
         if(_loc5_ && _loc2_)
         {
            §§goto(addr69);
         }
         addr74:
         var _loc3_:Rectangle = new Rectangle(0,0,1,1);
         §§push(this.config.gfxId);
         if(_loc6_)
         {
            var _loc4_:* = §§pop();
            if(_loc6_ || Boolean(_loc3_))
            {
               §§push(HorizionSettingsVo.CITY_PLAYFIELD_GFXID);
               if(_loc6_ || Boolean(_loc1_))
               {
                  §§push(_loc4_);
                  if(!_loc5_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc5_)
                        {
                        }
                        addr216:
                     }
                     else
                     {
                        §§push(HorizionSettingsVo.COASTAL_PLAYFIELD_GFXID);
                     }
                     addr208:
                     §§push(1);
                     if(_loc6_)
                     {
                        addr211:
                     }
                     §§goto(addr216);
                  }
                  addr207:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr208);
                  }
                  else
                  {
                     §§push(2);
                  }
                  §§goto(addr216);
               }
               §§goto(addr207);
               §§push(_loc4_);
            }
            §§push(0);
            if(!(_loc6_ || Boolean(_loc3_)))
            {
               §§goto(addr211);
            }
            §§goto(addr216);
         }
         switch(§§pop())
         {
            case 0:
               _loc1_.currentPlayfieldId = this.config.id;
               if(!(_loc5_ && Boolean(_loc1_)))
               {
                  _loc3_.x = 26;
                  if(!(_loc5_ && Boolean(this)))
                  {
                     _loc3_.y = 44;
                     if(_loc5_ && Boolean(_loc3_))
                     {
                        addr137:
                        _loc3_.x = 4;
                        if(_loc5_ && Boolean(_loc3_))
                        {
                        }
                        break;
                     }
                     addr220:
                     _loc1_.matrixCoordinates = _loc3_;
                     break;
                  }
               }
               _loc3_.y = 1;
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§goto(addr220);
               }
               break;
            case 1:
               _loc1_.currentPlayfieldId = this.config.id;
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§goto(addr137);
               }
               break;
            default:
               §§goto(addr220);
         }
         return _loc1_;
      }
      
      public function getPlayfieldConfigById(param1:uint) : ConfigPlayfieldDTO
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigPlayfieldDTO = null;
         for each(_loc2_ in this._configProxy.config.playfields)
         {
            if(_loc6_ || Boolean(this))
            {
               if(_loc2_.id == param1)
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
      
      public function getGroundTypeByCoordinates(param1:Point) : String
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc4_:ConfigGroundRestrictionDTO = null;
         var _loc5_:ConfigGroundRestrictionShapeDTO = null;
         var _loc6_:Array = null;
         var _loc7_:ConfigGroundRestrictionShapePointDTO = null;
         var _loc8_:Polygon = null;
         var _loc2_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:Dictionary = _loc2_.getRestrictions() as Dictionary;
         for each(_loc4_ in _loc3_)
         {
            if(!(_loc15_ && Boolean(param1)))
            {
               var _loc11_:int = 0;
               if(_loc16_ || Boolean(_loc3_))
               {
                  var _loc12_:* = _loc4_.configGroundRestrictionShapes;
                  loop1:
                  while(true)
                  {
                     for each(_loc5_ in _loc12_)
                     {
                        _loc6_ = new Array();
                        if(!(_loc15_ && Boolean(this)))
                        {
                           var _loc13_:int = 0;
                           if(_loc16_ || Boolean(this))
                           {
                              for each(_loc7_ in _loc5_.shapePoints)
                              {
                                 if(!(_loc15_ && Boolean(_loc2_)))
                                 {
                                    _loc6_.push(_loc7_);
                                 }
                              }
                           }
                           if(!_loc15_)
                           {
                              _loc6_.sortOn(["shapePosition"],Array.NUMERIC);
                           }
                        }
                        _loc8_ = new Polygon(_loc6_);
                        §§push(_loc8_.containsPoint(param1.x,param1.y));
                        if(!_loc15_)
                        {
                           §§push(§§pop());
                           if(!(_loc15_ && Boolean(this)))
                           {
                              if(§§pop())
                              {
                                 if(_loc16_ || Boolean(_loc3_))
                                 {
                                    §§pop();
                                    if(_loc16_)
                                    {
                                       §§push(_loc4_.playfieldId == this.config.id);
                                    }
                                    break loop1;
                                 }
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc16_)
                           {
                              break loop1;
                           }
                        }
                        continue loop1;
                     }
                  }
                  return _loc4_.groundType;
               }
            }
         }
         return NO_TYPE_OF_GROUND;
      }
   }
}

