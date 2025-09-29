package net.bigpoint.cityrama.model.field
{
   import com.baseoneonline.flash.geom.IntPoint;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import net.bigpoint.as3toolbox.pathwalkmanager.path.Terrain;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalker;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.StaticWalker;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.model.buffSystem.NeedMatrixProxy;
   import net.bigpoint.cityrama.model.cinema.CinemaProxy;
   import net.bigpoint.cityrama.model.common.ArrayMatrix3D;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.ground.PlaneProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.ground.vo.StreetObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructure;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IPlaneObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.ITimerInterest;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BoulderObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ClientFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.preloader.FilePreloadServiceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PierObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PlaneObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.SquareObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.StreetObject;
   import net.bigpoint.cityrama.view.field.ui.components.InteractiveObjectEvent;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ActivatorFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.BoulderFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CinemaFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CitySquareFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.DecorationFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.MysteryBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ProductionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.TownHallFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.event.BuildingObjectEvent;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BridgeFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.ClientFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PlayfieldSwitchFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IGameObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.field3d.event.Object3dEvent;
   import net.bigpoint.field3d.interfaces.IObject3D;
   import net.bigpoint.field3d.interfaces.IObject3dVo;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PlayfieldObjectsProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "PlayfieldObjectsProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "PlayfieldObjectsProxy";
      }
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _planeProxy:PlaneProxy;
      
      private var _playfieldInteractiveProxy:PlayfieldInteractiveProxy;
      
      private var _gameConfigProxy:GameConfigProxy;
      
      private var _needMatrixProxy:NeedMatrixProxy;
      
      private var _pathWalkProxy:PathWalkProxy;
      
      private var _ePro:EventProxy;
      
      private var _cP:CinemaProxy;
      
      private var _objectVosMatrix:ArrayMatrix3D;
      
      private var _object3DList:Vector.<IObject3D>;
      
      private var _interactiveList:Vector.<IInteraction>;
      
      private var _moveableList:Vector.<IGameObject>;
      
      private var _timerList:Vector.<ITimerInterest>;
      
      private var _productionBuildingList:Vector.<ProductionFieldObject>;
      
      private var _billboardList:Vector.<BillboardObject>;
      
      private var _expansionList:Vector.<ExpansionFieldObject>;
      
      private var _boulderList:Vector.<BoulderFieldObject>;
      
      private var _decorationList:Vector.<DecorationFieldObject>;
      
      private var _needShopList:Vector.<ShopFieldObject>;
      
      private var _residentialList:Vector.<ResidentialFieldObject>;
      
      private var _playfieldSwitchObjectList:Vector.<PlayfieldSwitchFieldObject>;
      
      private var _streetObjectList:Vector.<StreetObject>;
      
      private var _squareObjectList:Vector.<SquareObject>;
      
      private var _groundObjectList:Vector.<PlaneObject>;
      
      private var _pierObjectList:Vector.<PierObject>;
      
      private var _infrastructureBuildingList:Vector.<InfrastructureBuildingFieldObject>;
      
      private var _infrastructureInterfaceObjectsList:Vector.<IEmergencyInfrastructure>;
      
      private var _clientFieldObjectsList:Vector.<ClientFieldObject>;
      
      private var _activatorFieldObjectList:Vector.<ActivatorFieldObject>;
      
      private var _bridgeFieldObject:BridgeFieldObject;
      
      private var _cinemaFieldObject:CinemaFieldObject;
      
      public function PlayfieldObjectsProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
            if(_loc4_)
            {
            }
            addr76:
            this._gameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
            §§goto(addr84);
         }
         this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
         if(_loc4_)
         {
            this._playfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
            if(_loc4_ || _loc3_)
            {
               this._needMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
               if(_loc4_ || Boolean(this))
               {
               }
            }
            addr84:
            return;
         }
         §§goto(addr76);
      }
      
      public static function addIconOffsets(param1:BillboardObjectVo, param2:FilePreloadServiceProxy) : void
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc8_:XML = null;
         var _loc3_:XML = new XML(param2.service.getXML("iconOffsetXML"));
         var _loc4_:Point = new Point();
         var _loc5_:Point = new Point();
         var _loc6_:Point = new Point();
         var _loc7_:Point = new Point();
         var _loc9_:* = String(param1.configPlayfieldItemVo.gfxId);
         if(!(_loc13_ && Boolean(param2)))
         {
            if(param1.buildingDTO != null)
            {
               if(_loc14_ || Boolean(param2))
               {
                  §§push(_loc9_);
                  if(!(_loc13_ && Boolean(_loc3_)))
                  {
                     §§push(param1.buildingDTO.buildingLevel);
                     if(_loc14_)
                     {
                        §§push(§§pop() + 1);
                     }
                     §§push(§§pop() + §§pop());
                     if(!_loc14_)
                     {
                        addr97:
                        §§push(§§pop() + 1);
                     }
                  }
                  _loc9_ = §§pop();
                  if(_loc13_)
                  {
                  }
               }
               §§goto(addr101);
            }
            else
            {
               §§push(_loc9_);
               if(!(_loc13_ && Boolean(_loc3_)))
               {
                  §§goto(addr97);
               }
            }
            _loc9_ = §§pop();
            §§goto(addr101);
         }
         addr101:
         var _loc10_:Number = Number(_loc9_);
         if(!_loc13_)
         {
            if(_loc3_ == "")
            {
               throw new Error("Cannot load iconOffset.xml!");
            }
         }
         for each(_loc8_ in _loc3_..configItems.configItem)
         {
            if(_loc14_)
            {
               if(_loc10_ != Number(_loc8_.@id))
               {
                  continue;
               }
               if(_loc14_ || PlayfieldObjectsProxy)
               {
                  _loc4_.x = Number(_loc8_.iconOffsetX.text());
                  if(_loc14_)
                  {
                     _loc4_.y = Number(_loc8_.iconOffsetY.text());
                     if(_loc14_ || Boolean(param2))
                     {
                        _loc5_.x = Number(_loc8_.baseiconOffsetX.text());
                        if(_loc13_)
                        {
                        }
                        addr193:
                        _loc6_.x = Number(_loc8_.constructionIconOffsetX.text());
                        if(_loc14_)
                        {
                        }
                        break;
                     }
                     _loc5_.y = Number(_loc8_.baseiconOffsetY.text());
                     if(_loc14_ || PlayfieldObjectsProxy)
                     {
                        §§goto(addr193);
                     }
                  }
               }
               _loc6_.y = Number(_loc8_.constructionIconOffsetY.text());
               if(_loc14_ || Boolean(param1))
               {
               }
               addr230:
               _loc7_.y = Number(_loc8_.placementIconOffsetY.text());
               §§goto(addr193);
            }
            _loc7_.x = Number(_loc8_.placementIconOffsetX.text());
            if(!(_loc13_ && Boolean(param2)))
            {
               §§goto(addr230);
            }
            §§goto(addr193);
         }
         if(!(_loc13_ && Boolean(param2)))
         {
            param1.iconOffset = _loc4_;
            if(!(_loc13_ && PlayfieldObjectsProxy))
            {
               param1.baseIconOffset = _loc5_;
               if(_loc14_ || PlayfieldObjectsProxy)
               {
               }
               §§goto(addr289);
            }
            param1.constructionIconOffset = _loc6_;
            if(_loc14_)
            {
            }
            §§goto(addr289);
         }
         param1.placementIconOffset = _loc7_;
         addr289:
      }
      
      public function resetModel() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._object3DList = null;
            if(!(_loc2_ && Boolean(this)))
            {
               this._object3DList = new Vector.<IObject3D>();
               if(_loc1_)
               {
                  this._interactiveList = new Vector.<IInteraction>();
                  if(!_loc2_)
                  {
                     this._moveableList = new Vector.<IGameObject>();
                     if(_loc1_ || _loc1_)
                     {
                     }
                     §§goto(addr169);
                  }
                  this._timerList = new Vector.<ITimerInterest>();
                  if(_loc1_ || Boolean(this))
                  {
                     this._productionBuildingList = new Vector.<ProductionFieldObject>();
                     if(!_loc2_)
                     {
                        this._billboardList = new Vector.<BillboardObject>();
                        if(_loc1_)
                        {
                           this._expansionList = new Vector.<ExpansionFieldObject>();
                           if(_loc1_)
                           {
                              this._boulderList = new Vector.<BoulderFieldObject>();
                              if(!_loc2_)
                              {
                                 this._residentialList = new Vector.<ResidentialFieldObject>();
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr169);
                              }
                              §§goto(addr237);
                           }
                        }
                        §§goto(addr182);
                     }
                  }
                  addr148:
                  this._squareObjectList = new Vector.<SquareObject>();
                  if(_loc1_)
                  {
                     addr156:
                     this._groundObjectList = new Vector.<PlaneObject>();
                     if(!(_loc2_ && Boolean(this)))
                     {
                        addr169:
                        this._pierObjectList = new Vector.<PierObject>();
                        if(!(_loc2_ && _loc1_))
                        {
                           addr182:
                           this._needShopList = new Vector.<ShopFieldObject>();
                           if(!(_loc2_ && Boolean(this)))
                           {
                              addr195:
                              this._clientFieldObjectsList = new Vector.<ClientFieldObject>();
                              if(_loc1_ || _loc2_)
                              {
                                 this._activatorFieldObjectList = new Vector.<ActivatorFieldObject>();
                                 if(_loc1_ || Boolean(this))
                                 {
                                    addr221:
                                    this._infrastructureBuildingList = new Vector.<InfrastructureBuildingFieldObject>();
                                    if(_loc1_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr269);
                           }
                        }
                        this._infrastructureInterfaceObjectsList = new Vector.<IEmergencyInfrastructure>();
                        if(!_loc2_)
                        {
                           addr237:
                           this._needMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
                           if(_loc1_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr269);
                     }
                  }
                  §§goto(addr221);
               }
               this._playfieldInteractiveProxy = facade.retrieveProxy(PlayfieldInteractiveProxy.NAME) as PlayfieldInteractiveProxy;
               if(_loc1_)
               {
                  §§goto(addr269);
               }
               addr269:
               this._objectVosMatrix = new ArrayMatrix3D(this._playfieldProxy.fieldSize.x,this._playfieldProxy.fieldSize.y);
               return;
            }
            addr140:
            this._streetObjectList = new Vector.<StreetObject>();
            if(_loc1_)
            {
               §§goto(addr148);
            }
            §§goto(addr182);
         }
         this._playfieldSwitchObjectList = new Vector.<PlayfieldSwitchFieldObject>();
         if(!(_loc2_ && _loc1_))
         {
            this._decorationList = new Vector.<DecorationFieldObject>();
            if(_loc1_)
            {
               §§goto(addr140);
            }
            §§goto(addr195);
         }
         §§goto(addr156);
      }
      
      public function addGameObjectByData(param1:IGameObjectVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            §§push(param1 is BoulderObjectVo);
            if(!_loc2_)
            {
               §§goto(addr61);
            }
            if(§§pop())
            {
               if(_loc3_)
               {
                  this.checkForGroundLock(param1,true);
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr61);
         }
         sendNotification(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,param1);
         addr61:
         if(§§pop())
         {
            if(_loc3_ || Boolean(param1))
            {
               §§push((param1 as BoulderObjectVo).isStreetBoulder);
            }
         }
         this._objectVosMatrix.setObjectByCuboid(param1,param1.matrix3dCoordinates);
         if(_loc3_ || _loc2_)
         {
         }
      }
      
      public function removeGameObjectVofromMatrix(param1:IGameObjectVo) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:StreetObject = null;
         if(_loc7_ || _loc2_)
         {
            §§push(param1 is BoulderObjectVo);
            if(_loc7_)
            {
               §§goto(addr48);
            }
            if(§§pop())
            {
               if(_loc7_)
               {
               }
            }
            §§goto(addr48);
         }
         this.checkForGroundLock(param1,false);
         addr48:
         if(§§pop())
         {
            if(!(_loc6_ && _loc2_))
            {
               §§push((param1 as BoulderObjectVo).isStreetBoulder);
            }
         }
         var _loc2_:StreetObject = null;
         for each(_loc3_ in this._streetObjectList)
         {
            if(_loc7_ || Boolean(this))
            {
               if(!RandomUtilities.isEqual(param1,_loc3_.streetObjectVo,false))
               {
                  continue;
               }
            }
            _loc2_ = _loc3_;
         }
         if(_loc7_)
         {
            if(_loc2_)
            {
               if(_loc7_)
               {
               }
            }
            §§goto(addr173);
         }
         §§push(_loc2_.streetObjectVo);
         if(_loc7_)
         {
            §§push(Boolean(§§pop().configPlayfieldItemVo.driveable));
            if(_loc7_ || Boolean(_loc2_))
            {
               if(§§pop())
               {
                  if(_loc7_ || Boolean(_loc2_))
                  {
                  }
               }
               addr137:
               if(§§pop())
               {
                  if(_loc6_)
                  {
                  }
                  §§goto(addr173);
               }
               §§push(_loc2_.streetObjectVo);
               if(_loc7_)
               {
                  if(§§pop().configPlayfieldItemVo.driveable)
                  {
                     if(_loc7_ || Boolean(_loc3_))
                     {
                     }
                     §§goto(addr173);
                  }
                  addr161:
                  §§push(_loc2_.streetObjectVo);
               }
            }
            §§pop();
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               §§push(_loc2_.streetObjectVo);
               if(!_loc6_)
               {
                  §§goto(addr137);
                  §§push(Boolean(§§pop().configPlayfieldItemVo.walkable));
               }
            }
            §§goto(addr161);
         }
         if(§§pop().configPlayfieldItemVo.walkable)
         {
            if(_loc7_ || Boolean(param1))
            {
            }
            §§goto(addr173);
         }
         addr173:
         this._objectVosMatrix.setObjectByCuboid(null,param1.matrix3dCoordinates);
      }
      
      private function checkForGroundLock(param1:IGameObjectVo, param2:Boolean) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc5_:StaticWalker = null;
         var _loc6_:IWalker = null;
         var _loc3_:Cuboid = param1.matrix3dCoordinates.clone() as Cuboid;
         if(!_loc10_)
         {
            §§push(_loc3_);
            §§push(_loc3_.z);
            if(_loc9_)
            {
               §§push(§§pop() - 1);
            }
            §§pop().z = §§pop();
         }
         var _loc4_:IGameObjectVo = this.getGameObjectByCuboid(_loc3_);
         §§push(Boolean(_loc4_));
         if(!_loc10_)
         {
            if(§§pop())
            {
               if(_loc10_)
               {
               }
               §§goto(addr94);
            }
            addr66:
            if(§§pop())
            {
               if(!(_loc10_ && Boolean(_loc3_)))
               {
                  (_loc4_ as PlaneObjectVo).userInteractionLocked = param2;
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     addr94:
                     if(§§pop())
                     {
                        addr95:
                        _loc5_ = new StaticWalker((param1 as BoulderObjectVo).boulderVo.id.toString(),Terrain.TYPE_ALL_TERRAINS);
                        _loc5_.waypoints.push(new IntPoint(param1.matrix3dCoordinates.x,param1.matrix3dCoordinates.y));
                        if(_loc9_)
                        {
                           this._pathWalkProxy.addWalker(_loc5_);
                        }
                     }
                     else
                     {
                        for each(_loc6_ in this._pathWalkProxy.pathwalkManager.walkerContainer.walkers)
                        {
                           if(_loc6_.id == (param1 as BoulderObjectVo).boulderVo.id.toString())
                           {
                              if(_loc9_ || Boolean(_loc3_))
                              {
                                 this._pathWalkProxy.pathwalkManager.walkerContainer.killWalker(_loc6_);
                              }
                           }
                        }
                     }
                     return;
                     §§push(param2);
                  }
               }
               §§goto(addr95);
            }
            §§goto(addr94);
         }
         §§pop();
         if(!(_loc10_ && Boolean(this)))
         {
            §§push(_loc4_ is PlaneObjectVo);
            if(!(_loc10_ && Boolean(param1)))
            {
               §§goto(addr66);
            }
            §§goto(addr94);
         }
         §§goto(addr95);
      }
      
      public function reAddGameObjVoToMatrix(param1:IGameObjectVo, param2:IInteraction = null) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:StreetObject = null;
         var _loc4_:StreetObject = null;
         if(_loc7_)
         {
            this._objectVosMatrix.setObjectByCuboid(param1,param1.matrix3dCoordinates);
            if(_loc8_)
            {
            }
            addr33:
            _loc3_ = param2 as StreetObject;
            if(_loc7_ || Boolean(_loc3_))
            {
               if(_loc3_)
               {
                  if(_loc8_ && Boolean(param1))
                  {
                  }
                  addr118:
                  §§push(_loc3_.streetObjectVo);
                  if(!_loc8_)
                  {
                     if(§§pop().configPlayfieldItemVo.driveable)
                     {
                        if(_loc7_ || Boolean(_loc3_))
                        {
                        }
                     }
                     §§push(_loc3_.streetObjectVo);
                  }
                  if(!§§pop().configPlayfieldItemVo.walkable)
                  {
                  }
               }
               for each(_loc4_ in this._streetObjectList)
               {
                  if(!(_loc8_ && Boolean(param2)))
                  {
                     sendNotification(ApplicationNotificationConstants.GROUND_GENERATE_STREETS_TEXTURES_COMMAND,_loc4_);
                  }
               }
               addr157:
               return;
               addr121:
            }
            §§push(_loc3_.streetObjectVo);
            if(!(_loc8_ && Boolean(param2)))
            {
               §§push(Boolean(§§pop().configPlayfieldItemVo.driveable));
               if(_loc7_ || Boolean(param1))
               {
                  if(§§pop())
                  {
                     if(_loc7_ || Boolean(param1))
                     {
                        §§pop();
                        if(_loc7_)
                        {
                           §§push(_loc3_.streetObjectVo);
                           if(_loc8_)
                           {
                           }
                        }
                        §§goto(addr118);
                     }
                  }
               }
               addr99:
               if(§§pop())
               {
                  if(_loc7_)
                  {
                  }
                  §§goto(addr121);
               }
               §§goto(addr118);
            }
            §§goto(addr99);
            §§push(Boolean(§§pop().configPlayfieldItemVo.walkable));
         }
         if(param1 is StreetObjectVo)
         {
            §§goto(addr33);
         }
         §§goto(addr157);
      }
      
      public function getGameObjectByCuboid(param1:Cuboid) : IGameObjectVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._objectVosMatrix.getObjectByCuboid(param1);
         if(_loc3_)
         {
            if(_loc2_ == null)
            {
               if(!_loc4_)
               {
                  return null;
               }
            }
         }
         return _loc2_ as IGameObjectVo;
      }
      
      public function getGameObjectsByCuboid(param1:Cuboid) : Vector.<IGameObjectVo>
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:Object = null;
         var _loc2_:Vector.<IGameObjectVo> = new Vector.<IGameObjectVo>();
         for each(_loc3_ in this._objectVosMatrix.getObjectsByCuboid(param1))
         {
            if(!(_loc7_ && Boolean(this)))
            {
               if(!(_loc3_ is IGameObjectVo))
               {
                  continue;
               }
               if(_loc7_ && Boolean(param1))
               {
                  continue;
               }
            }
            _loc2_.push(_loc3_ as IGameObjectVo);
         }
         return _loc2_;
      }
      
      public function getResidentialsByRect(param1:Rectangle) : Vector.<ResidentialFieldObject>
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc3_:Object = null;
         var _loc4_:ResidentialFieldObjectVo = null;
         var _loc5_:ResidentialFieldObject = null;
         var _loc2_:Vector.<ResidentialFieldObject> = new Vector.<ResidentialFieldObject>();
         for each(_loc3_ in this._needMatrixProxy.residentialMatrix.getObjectsByRect(param1))
         {
            _loc4_ = _loc3_ as ResidentialFieldObjectVo;
            if(_loc4_.buildingDTO != null)
            {
               for each(_loc5_ in this._residentialList)
               {
                  §§push(_loc5_.residentialFieldObjectVo);
                  if(_loc10_)
                  {
                     §§push(§§pop().buildingDTO == null);
                     if(_loc10_ || Boolean(_loc3_))
                     {
                        §§push(!§§pop());
                        if(_loc10_ || Boolean(_loc2_))
                        {
                           if(§§pop())
                           {
                              if(_loc11_)
                              {
                              }
                           }
                        }
                        addr118:
                        if(§§pop())
                        {
                           if(!_loc11_)
                           {
                              addr121:
                              _loc2_.push(_loc5_);
                           }
                           break;
                        }
                        continue;
                     }
                     §§pop();
                     if(!_loc11_)
                     {
                        §§push(_loc5_.residentialFieldObjectVo);
                     }
                     §§goto(addr121);
                  }
                  §§goto(addr118);
                  §§push(§§pop().buildingDTO.id == _loc4_.buildingDTO.id);
               }
            }
         }
         return _loc2_;
      }
      
      public function getExpansionByRect(param1:Rectangle) : Vector.<ExpansionFieldObject>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ExpansionFieldObject = null;
         var _loc2_:Vector.<ExpansionFieldObject> = new Vector.<ExpansionFieldObject>();
         for each(_loc3_ in this._expansionList)
         {
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               §§push(param1.x + param1.width <= _loc3_.expansionFieldObjectVo.configOrigin.px);
               if(_loc7_)
               {
                  §§push(§§pop());
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     if(!§§pop())
                     {
                        if(!_loc6_)
                        {
                           §§pop();
                           if(_loc7_)
                           {
                           }
                           addr152:
                           §§push(param1.x >= _loc3_.expansionFieldObjectVo.configOrigin.px + _loc3_.expansionFieldObjectVo.configOrigin.sx);
                           if(!_loc6_)
                           {
                              addr121:
                              §§push(§§pop());
                           }
                           if(§§pop())
                           {
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 addr160:
                              }
                           }
                           else
                           {
                              _loc2_.push(_loc3_);
                           }
                           continue;
                        }
                     }
                     addr88:
                     §§push(§§pop());
                     if(!(_loc6_ && Boolean(this)))
                     {
                        if(!§§pop())
                        {
                           if(_loc6_ && Boolean(_loc3_))
                           {
                           }
                        }
                        §§goto(addr121);
                     }
                  }
                  if(!§§pop())
                  {
                     if(_loc7_)
                     {
                        addr125:
                        §§pop();
                        if(!(_loc7_ || Boolean(this)))
                        {
                           continue;
                        }
                        §§push(param1.y >= _loc3_.expansionFieldObjectVo.configOrigin.py + _loc3_.expansionFieldObjectVo.configOrigin.sy);
                     }
                  }
                  §§goto(addr152);
               }
               §§pop();
               if(_loc7_)
               {
                  §§goto(addr152);
               }
               §§goto(addr160);
            }
            §§push(param1.y + param1.height <= _loc3_.expansionFieldObjectVo.configOrigin.py);
            if(!_loc6_)
            {
               §§goto(addr88);
            }
            §§goto(addr125);
         }
         return _loc2_;
      }
      
      public function getEmergencyableBuildingsByRect(param1:Rectangle) : Vector.<BillboardObject>
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:BillboardObject = null;
         var _loc2_:Vector.<BillboardObject> = new Vector.<BillboardObject>();
         for each(_loc3_ in this._billboardList)
         {
            if(!(_loc7_ && Boolean(param1)))
            {
               if(_loc3_.billboardObjectVo.buildingDTO == null)
               {
                  if(!_loc7_)
                  {
                     continue;
                  }
                  addr124:
                  §§push(param1.x >= _loc3_.billboardObjectVo.matrixCoordinates.x + _loc3_.billboardObjectVo.configPlayfieldItemVo.sizeX);
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     addr143:
                     §§push(§§pop());
                  }
                  §§pop();
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     addr160:
                     if(param1.y < _loc3_.billboardObjectVo.matrixCoordinates.y + _loc3_.billboardObjectVo.configPlayfieldItemVo.sizeY)
                     {
                        _loc2_.push(_loc3_);
                        continue;
                     }
                     if(!(_loc6_ || Boolean(_loc3_)))
                     {
                        continue;
                     }
                  }
               }
               else
               {
                  §§push(param1.x + param1.width <= _loc3_.billboardObjectVo.matrixCoordinates.x);
                  if(_loc6_)
                  {
                     §§push(§§pop());
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        if(!§§pop())
                        {
                           if(!(_loc7_ && Boolean(this)))
                           {
                              §§pop();
                              if(_loc6_ || Boolean(_loc2_))
                              {
                                 §§push(param1.y + param1.height <= _loc3_.billboardObjectVo.matrixCoordinates.y);
                                 if(_loc7_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr143);
                              }
                           }
                           §§goto(addr124);
                        }
                     }
                  }
                  §§push(§§pop());
                  if(!_loc7_)
                  {
                     if(!§§pop())
                     {
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§pop();
                           if(!_loc7_)
                           {
                              §§goto(addr124);
                           }
                           §§goto(addr160);
                        }
                        §§goto(addr124);
                     }
                     §§goto(addr143);
                  }
               }
               if(!§§pop())
               {
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§goto(addr124);
                  }
               }
               §§goto(addr160);
            }
         }
         return _loc2_;
      }
      
      public function getColBy2DCoordinates(param1:int, param2:int) : Array
      {
         return this._objectVosMatrix.getColBy2DCoordinates(param1,param2);
      }
      
      public function isFree(param1:Cuboid) : Boolean
      {
         return this._objectVosMatrix.getObjectByCuboid(param1) == null;
      }
      
      public function isOwnPosition(param1:Cuboid, param2:Object) : Boolean
      {
         var _loc3_:Object = this._objectVosMatrix.getObjectByCuboid(param1);
         return _loc3_ == param2;
      }
      
      public function iPlaneObjectVosByCuboid(param1:Cuboid) : Vector.<IPlaneObjectVo>
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc4_:Object = null;
         var _loc5_:IPlaneObjectVo = null;
         var _loc6_:* = false;
         var _loc2_:Vector.<IPlaneObjectVo> = new Vector.<IPlaneObjectVo>();
         var _loc3_:Vector.<Object> = this.planeProxy.groundMatrix3d.getObjectsByCuboid(param1);
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_ as IPlaneObjectVo;
            §§push(_loc5_.isConnectedToStreet);
            if(_loc10_)
            {
               if(!§§pop())
               {
                  continue;
               }
               if(_loc10_ || Boolean(param1))
               {
                  §§push(true);
                  if(_loc10_)
                  {
                     _loc6_ = §§pop();
                     if(!(_loc9_ && Boolean(this)))
                     {
                        §§push(param1.right == _loc5_.matrixCoordinates.right);
                        if(_loc10_)
                        {
                           §§push(§§pop());
                           if(!_loc9_)
                           {
                              if(§§pop())
                              {
                                 if(_loc10_)
                                 {
                                    §§pop();
                                    if(_loc10_ || Boolean(_loc3_))
                                    {
                                       §§push(param1.top == _loc5_.matrixCoordinates.top);
                                       if(_loc9_ && Boolean(_loc3_))
                                       {
                                       }
                                       addr258:
                                       addr257:
                                       if(§§pop())
                                       {
                                          if(_loc10_ || Boolean(_loc2_))
                                          {
                                             addr266:
                                             §§pop();
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                                §§push(param1.bottom == _loc5_.matrixCoordinates.bottom);
                                                if(_loc10_)
                                                {
                                                }
                                                addr304:
                                                if(§§pop())
                                                {
                                                   if(_loc10_ || Boolean(this))
                                                   {
                                                      addr312:
                                                      _loc2_.push(_loc5_);
                                                   }
                                                }
                                             }
                                             continue;
                                          }
                                       }
                                       addr282:
                                       if(§§pop())
                                       {
                                          if(!_loc10_)
                                          {
                                             continue;
                                          }
                                          addr285:
                                          §§push(false);
                                          if(_loc10_)
                                          {
                                             addr288:
                                             _loc6_ = §§pop();
                                             if(_loc9_ && Boolean(_loc2_))
                                             {
                                             }
                                             §§goto(addr312);
                                          }
                                          §§goto(addr304);
                                       }
                                    }
                                    §§goto(addr304);
                                    §§push(_loc6_);
                                 }
                              }
                              if(§§pop())
                              {
                                 if(_loc10_ || Boolean(this))
                                 {
                                    §§push(false);
                                    if(_loc10_)
                                    {
                                    }
                                    §§goto(addr282);
                                 }
                                 addr179:
                                 §§push(false);
                                 if(_loc10_ || Boolean(_loc3_))
                                 {
                                    _loc6_ = §§pop();
                                    if(!_loc9_)
                                    {
                                       addr190:
                                       §§push(param1.left == _loc5_.matrixCoordinates.left);
                                       if(!(_loc9_ && Boolean(_loc2_)))
                                       {
                                          §§push(§§pop());
                                          if(_loc10_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc9_ && Boolean(_loc3_))
                                                {
                                                }
                                             }
                                             addr230:
                                             if(§§pop())
                                             {
                                                if(_loc9_)
                                                {
                                                }
                                             }
                                          }
                                          §§goto(addr258);
                                       }
                                    }
                                    §§goto(addr312);
                                 }
                                 §§goto(addr266);
                              }
                              addr129:
                              §§push(param1.right == _loc5_.matrixCoordinates.right);
                              if(_loc10_)
                              {
                                 §§push(§§pop());
                                 if(_loc10_)
                                 {
                                 }
                                 §§goto(addr258);
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc10_ || Boolean(this))
                              {
                                 §§pop();
                                 if(_loc9_)
                                 {
                                    continue;
                                 }
                                 §§push(param1.bottom == _loc5_.matrixCoordinates.bottom);
                                 if(_loc9_ && Boolean(param1))
                                 {
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc10_ || Boolean(this))
                              {
                                 §§goto(addr179);
                              }
                              §§goto(addr285);
                           }
                           §§goto(addr190);
                        }
                        _loc6_ = §§pop();
                        if(_loc9_ && Boolean(_loc3_))
                        {
                           continue;
                        }
                        §§goto(addr129);
                     }
                     §§push(false);
                     if(_loc10_ || Boolean(param1))
                     {
                     }
                     §§goto(addr304);
                  }
                  addr241:
                  _loc6_ = §§pop();
                  if(!(_loc10_ || Boolean(this)))
                  {
                     continue;
                  }
               }
               §§push(param1.left == _loc5_.matrixCoordinates.left);
               if(!_loc9_)
               {
                  §§goto(addr257);
               }
               §§goto(addr288);
            }
            §§pop();
            if(!(_loc10_ || Boolean(this)))
            {
               continue;
            }
            §§push(param1.top == _loc5_.matrixCoordinates.top);
            if(!_loc9_)
            {
               §§goto(addr230);
            }
            §§goto(addr241);
         }
         return _loc2_;
      }
      
      public function getObjectByVo(param1:IObject3dVo) : IObject3D
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:IObject3D = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._object3DList;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc5_)
               {
                  §§push(_loc2_ == null);
                  if(_loc6_)
                  {
                     §§push(!§§pop());
                     if(_loc6_)
                     {
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                           }
                        }
                     }
                     §§pop();
                     if(!(_loc6_ || Boolean(_loc3_)))
                     {
                        continue;
                     }
                  }
                  addr70:
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                        break;
                     }
                  }
                  continue;
               }
               §§goto(addr70);
               §§push(_loc2_.fieldObject3dVo == param1);
            }
            return null;
         }
         return _loc2_;
      }
      
      public function getFirstNullBillboard() : BillboardObject
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:IObject3D = null;
         var _loc3_:* = this._object3DList;
         for each(_loc1_ in _loc3_)
         {
            if(_loc5_)
            {
               §§push(_loc1_ is BillboardObject);
               if(!(_loc4_ && _loc3_))
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§pop();
                        if(!(_loc5_ || Boolean(_loc1_)))
                        {
                           continue;
                        }
                        §§push(BillboardObject(_loc1_).billboardObjectVo.buildingDTO == null);
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc5_ || Boolean(_loc1_))
                  {
                     return BillboardObject(_loc1_);
                  }
               }
            }
         }
         return null;
      }
      
      public function getBillboardById(param1:Number) : BillboardObject
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:IObject3D = null;
         var _loc3_:BillboardObject = null;
         var _loc4_:DecorationFieldObjectVo = null;
         var _loc5_:BoulderObjectVo = null;
         var _loc6_:int = 0;
         var _loc7_:* = this._object3DList;
         while(true)
         {
            for each(_loc2_ in _loc7_)
            {
               if(!(_loc8_ && Boolean(this)))
               {
                  if(!(_loc2_ is BillboardObject))
                  {
                     continue;
                  }
               }
               _loc3_ = _loc2_ as BillboardObject;
               if(_loc9_)
               {
                  §§push(_loc3_.billboardObjectVo.buildingDTO == null);
                  if(!(_loc8_ && Boolean(_loc3_)))
                  {
                     §§push(!§§pop());
                     if(!_loc8_)
                     {
                        if(§§pop())
                        {
                           if(!_loc8_)
                           {
                              §§pop();
                              if(!_loc8_)
                              {
                                 §§push(param1 == _loc3_.billboardObjectVo.buildingDTO.id);
                                 if(_loc9_ || Boolean(_loc2_))
                                 {
                                 }
                                 addr203:
                                 if(§§pop())
                                 {
                                    _loc5_ = BoulderObjectVo(_loc3_.billboardObjectVo);
                                    addr204:
                                    if(_loc8_)
                                    {
                                       break;
                                    }
                                    if(param1 == _loc5_.boulderVo.id)
                                    {
                                       if(!(_loc8_ && Boolean(_loc3_)))
                                       {
                                          break;
                                       }
                                    }
                                 }
                                 continue;
                              }
                              addr104:
                              §§push(_loc3_ is DecorationFieldObject);
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc8_)
                                    {
                                    }
                                    §§goto(addr204);
                                 }
                                 addr200:
                                 §§push(_loc3_ is BoulderFieldObject);
                              }
                              §§goto(addr203);
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        return _loc3_;
                     }
                  }
                  else
                  {
                     §§goto(addr104);
                  }
                  §§goto(addr203);
               }
               _loc4_ = DecorationFieldObjectVo(_loc3_.billboardObjectVo);
               §§push(_loc4_);
               if(_loc9_)
               {
                  §§push(§§pop());
                  if(!_loc8_)
                  {
                     if(§§pop())
                     {
                        addr182:
                        if(!_loc8_)
                        {
                           §§pop();
                           if(!_loc8_)
                           {
                              §§push(_loc4_.decorationVo);
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                                 if(_loc9_ || Boolean(_loc2_))
                                 {
                                 }
                              }
                              addr176:
                              §§push(§§pop().dto == null);
                              if(_loc9_)
                              {
                              }
                           }
                           addr174:
                           §§goto(addr176);
                           §§push(_loc4_.decorationVo);
                        }
                        if(§§pop())
                        {
                           if(_loc9_ || Boolean(_loc3_))
                           {
                              if(param1 == _loc4_.decorationVo.dto.id)
                              {
                                 if(_loc8_)
                                 {
                                 }
                              }
                           }
                           return _loc3_;
                        }
                        §§goto(addr200);
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        §§pop();
                        if(_loc9_)
                        {
                           §§goto(addr174);
                        }
                        §§goto(addr200);
                     }
                  }
               }
               §§goto(addr182);
               §§push(!§§pop());
            }
            return null;
         }
         return _loc3_;
      }
      
      public function getPlaneObjectByVo(param1:IGameObjectVo) : IPlaneObject
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:StreetObject = null;
         var _loc3_:SquareObject = null;
         var _loc4_:PlaneObject = null;
         var _loc5_:PierObject = null;
         var _loc6_:* = 0;
         var _loc7_:* = this._streetObjectList;
         while(true)
         {
            §§push(§§hasnext(_loc7_,_loc6_));
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               if(§§pop())
               {
                  _loc2_ = §§nextvalue(_loc6_,_loc7_);
                  if(_loc8_)
                  {
                     §§push(_loc2_ == null);
                     if(!_loc8_)
                     {
                        §§pop();
                        if(_loc8_)
                        {
                           §§goto(addr64);
                           §§push(_loc2_.streetObjectVo == param1);
                        }
                     }
                     §§push(!§§pop());
                     if(!_loc9_)
                     {
                        if(§§pop())
                        {
                           if(_loc8_ || Boolean(this))
                           {
                           }
                        }
                     }
                     addr64:
                     if(§§pop())
                     {
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           break;
                        }
                     }
                     continue;
                     break;
                  }
                  continue;
               }
               if(_loc8_ || Boolean(param1))
               {
                  if(_loc8_)
                  {
                     if(!(_loc9_ && Boolean(this)))
                     {
                        §§push(0);
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           _loc6_ = §§pop();
                           if(_loc8_)
                           {
                              _loc7_ = this._squareObjectList;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc7_,_loc6_));
                                 if(_loc9_ && Boolean(param1))
                                 {
                                 }
                                 addr257:
                                 loop2:
                                 while(true)
                                 {
                                    if(§§pop())
                                    {
                                       _loc4_ = §§nextvalue(_loc6_,_loc7_);
                                       §§push(_loc4_ == null);
                                       if(!_loc9_)
                                       {
                                          §§push(!§§pop());
                                          if(!(_loc9_ && Boolean(_loc2_)))
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc8_)
                                                {
                                                }
                                             }
                                             addr244:
                                             if(§§pop())
                                             {
                                                if(_loc8_)
                                                {
                                                   §§goto(addr247);
                                                }
                                             }
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc7_,_loc6_));
                                                if(!(_loc8_ || Boolean(this)))
                                                {
                                                   break loop2;
                                                }
                                                continue loop2;
                                             }
                                             addr249:
                                          }
                                       }
                                       §§pop();
                                       if(_loc8_)
                                       {
                                          §§goto(addr244);
                                          §§push(_loc4_.planeObjectVo == param1);
                                       }
                                       addr247:
                                       return _loc4_;
                                    }
                                    if(_loc8_ || Boolean(param1))
                                    {
                                       addr265:
                                       if(_loc8_ || Boolean(_loc3_))
                                       {
                                          §§goto(addr346);
                                       }
                                       §§goto(addr345);
                                    }
                                 }
                                 loop3:
                                 while(§§pop())
                                 {
                                    _loc5_ = §§nextvalue(_loc6_,_loc7_);
                                    §§push(_loc5_ == null);
                                    if(_loc8_ || Boolean(this))
                                    {
                                       §§push(!§§pop());
                                       if(!_loc9_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc8_)
                                             {
                                                §§pop();
                                                addr342:
                                                if(!(_loc9_ && Boolean(_loc3_)))
                                                {
                                                   §§push(_loc5_.objectVo == param1);
                                                }
                                                while(true)
                                                {
                                                   continue loop3;
                                                }
                                                addr342:
                                             }
                                          }
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(!_loc9_)
                                       {
                                          return _loc5_;
                                       }
                                    }
                                    §§goto(addr342);
                                 }
                              }
                              return _loc3_;
                              addr162:
                              addr171:
                           }
                        }
                        addr282:
                        _loc6_ = §§pop();
                        if(!(_loc9_ && Boolean(this)))
                        {
                           _loc7_ = this._pierObjectList;
                           §§goto(addr342);
                        }
                        addr345:
                        §§goto(addr346);
                     }
                     addr198:
                     §§push(0);
                     if(_loc8_ || Boolean(_loc2_))
                     {
                        _loc6_ = §§pop();
                        if(!_loc9_)
                        {
                           _loc7_ = this._groundObjectList;
                           §§goto(addr249);
                        }
                        addr346:
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           addr281:
                           §§push(0);
                        }
                        return null;
                     }
                     §§goto(addr282);
                  }
                  addr190:
                  if(_loc8_ || Boolean(param1))
                  {
                     §§goto(addr198);
                  }
                  §§goto(addr281);
               }
               §§goto(addr345);
            }
            while(true)
            {
               if(!§§pop())
               {
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     if(_loc8_)
                     {
                        §§goto(addr190);
                     }
                     §§goto(addr345);
                  }
                  §§goto(addr265);
               }
               else
               {
                  _loc3_ = §§nextvalue(_loc6_,_loc7_);
                  if(_loc8_)
                  {
                     §§push(_loc3_ == null);
                     if(!(_loc9_ && Boolean(_loc3_)))
                     {
                        §§push(!§§pop());
                        if(_loc8_)
                        {
                        }
                        addr154:
                        if(§§pop())
                        {
                           if(_loc9_ && Boolean(_loc3_))
                           {
                           }
                           §§goto(addr162);
                        }
                        §§goto(addr171);
                     }
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                           §§pop();
                           if(_loc9_ && Boolean(_loc3_))
                           {
                           }
                           §§goto(addr162);
                        }
                     }
                  }
                  §§goto(addr154);
                  §§push(_loc3_.squareObjectVo == param1);
               }
               §§goto(addr257);
            }
         }
         return _loc2_;
      }
      
      public function getPlaneObjectById(param1:Number) : IPlaneObject
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:StreetObject = null;
         var _loc3_:SquareObject = null;
         var _loc4_:PlaneObject = null;
         var _loc5_:PierObject = null;
         var _loc6_:* = 0;
         var _loc7_:* = this._streetObjectList;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc7_,_loc6_));
            if(!_loc9_)
            {
               if(!§§pop())
               {
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     if(!(_loc9_ && Boolean(this)))
                     {
                        if(_loc8_ || Boolean(param1))
                        {
                           §§push(0);
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              _loc6_ = §§pop();
                              if(_loc8_ || Boolean(_loc2_))
                              {
                                 _loc7_ = this._squareObjectList;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc7_,_loc6_));
                                    if(!_loc9_)
                                    {
                                       break loop0;
                                    }
                                    break;
                                 }
                                 loop2:
                                 while(§§pop())
                                 {
                                    _loc5_ = §§nextvalue(_loc6_,_loc7_);
                                    §§push(_loc5_.objectVo.groundDTO == null);
                                    if(!_loc9_)
                                    {
                                       §§push(!§§pop());
                                       if(_loc8_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc8_ || Boolean(_loc2_))
                                             {
                                             }
                                          }
                                       }
                                       §§pop();
                                       addr366:
                                       if(_loc8_)
                                       {
                                          §§push(param1 == _loc5_.objectVo.groundDTO.id);
                                       }
                                       while(true)
                                       {
                                          continue loop2;
                                       }
                                       addr366:
                                    }
                                    if(§§pop())
                                    {
                                       if(!(_loc9_ && Boolean(param1)))
                                       {
                                          return _loc5_ as IPlaneObject;
                                       }
                                    }
                                    §§goto(addr366);
                                 }
                                 addr368:
                                 addr367:
                                 addr193:
                              }
                              §§goto(addr221);
                           }
                           addr218:
                           _loc6_ = §§pop();
                           if(!_loc9_)
                           {
                              addr221:
                              _loc7_ = this._groundObjectList;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc7_,_loc6_));
                                 if(!_loc9_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc8_ || Boolean(_loc2_))
                                       {
                                          if(!(_loc9_ && Boolean(param1)))
                                          {
                                             if(!(_loc9_ && Boolean(_loc3_)))
                                             {
                                                addr300:
                                                _loc6_ = 0;
                                                if(_loc9_ && Boolean(_loc3_))
                                                {
                                                }
                                             }
                                          }
                                          addr308:
                                          _loc7_ = this._pierObjectList;
                                          §§goto(addr366);
                                       }
                                       §§goto(addr368);
                                    }
                                    else
                                    {
                                       _loc4_ = §§nextvalue(_loc6_,_loc7_);
                                       §§push(_loc4_.planeObjectVo.groundDTO == null);
                                       if(_loc8_ || Boolean(param1))
                                       {
                                          §§push(!§§pop());
                                          if(_loc9_)
                                          {
                                          }
                                          addr251:
                                          §§pop();
                                          if(!(_loc9_ && Boolean(_loc3_)))
                                          {
                                             addr265:
                                             if(param1 == _loc4_.planeObjectVo.groundDTO.id)
                                             {
                                                if(!_loc9_)
                                                {
                                                   break;
                                                }
                                             }
                                          }
                                          continue;
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc8_)
                                          {
                                             §§goto(addr251);
                                          }
                                       }
                                       §§goto(addr265);
                                    }
                                 }
                                 §§goto(addr367);
                              }
                              return _loc2_ as IPlaneObject;
                           }
                        }
                        §§goto(addr370);
                     }
                     addr370:
                     return null;
                  }
                  addr204:
                  if(!_loc9_)
                  {
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§push(0);
                        if(!_loc9_)
                        {
                           §§goto(addr218);
                        }
                     }
                     §§goto(addr300);
                  }
                  §§goto(addr308);
               }
               else
               {
                  _loc2_ = §§nextvalue(_loc6_,_loc7_);
                  if(_loc8_)
                  {
                     §§push(_loc2_.planeObjectVo.groundDTO == null);
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        §§push(!§§pop());
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           if(§§pop())
                           {
                              if(_loc9_)
                              {
                              }
                           }
                        }
                        §§pop();
                        if(!_loc8_)
                        {
                           continue;
                        }
                     }
                     addr73:
                     if(§§pop())
                     {
                        if(_loc8_ || Boolean(this))
                        {
                           return _loc2_ as IPlaneObject;
                        }
                     }
                     continue;
                  }
                  §§goto(addr73);
                  §§push(param1 == _loc2_.planeObjectVo.groundDTO.id);
               }
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               if(_loc8_ || Boolean(_loc2_))
               {
                  §§goto(addr204);
               }
               §§goto(addr368);
            }
            else
            {
               _loc3_ = §§nextvalue(_loc6_,_loc7_);
               if(_loc8_)
               {
                  §§push(_loc3_.planeObjectVo.groundDTO == null);
                  if(!_loc9_)
                  {
                     §§push(!§§pop());
                     if(_loc8_ || Boolean(_loc3_))
                     {
                     }
                     addr186:
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                           return _loc3_ as IPlaneObject;
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        §§pop();
                        if(_loc8_ || Boolean(this))
                        {
                           §§push(param1 == _loc3_.planeObjectVo.groundDTO.id);
                        }
                     }
                  }
                  §§goto(addr186);
               }
               §§goto(addr193);
            }
         }
      }
      
      public function get objectList() : Vector.<IObject3D>
      {
         return this._object3DList;
      }
      
      public function addObjectToObjectList(param1:*) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:StreetObject = null;
         var _loc3_:SquareObject = null;
         var _loc4_:PierObject = null;
         var _loc5_:ResidentialFieldObject = null;
         if(_loc6_)
         {
            §§push(param1 is IObject3D);
            if(_loc6_)
            {
               if(§§pop())
               {
                  if(!(_loc7_ && Boolean(this)))
                  {
                     this._object3DList.push(param1 as IObject3D);
                     if(_loc6_)
                     {
                        this.configureObject3dListener(param1 as IObject3D);
                        if(_loc6_ || Boolean(_loc3_))
                        {
                        }
                        addr1076:
                        §§push(param1 is PlayfieldSwitchFieldObject);
                        if(_loc6_)
                        {
                           addr1081:
                           if(§§pop())
                           {
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 this._playfieldSwitchObjectList.push(param1);
                                 if(_loc7_)
                                 {
                                 }
                                 addr1227:
                                 this._cinemaFieldObject.invalidateIconStateManager();
                                 return;
                                 addr1225:
                              }
                              addr1118:
                              §§push(this._cinemaFieldObject);
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 §§push(§§pop().cinemaFieldObjectVo);
                                 if(_loc6_)
                                 {
                                    §§push(this.cinemaProxy);
                                    if(_loc6_)
                                    {
                                       §§push(§§pop().maxViews);
                                       if(!_loc7_)
                                       {
                                          §§pop().maxViews = §§pop();
                                          if(_loc6_ || param1)
                                          {
                                             addr1145:
                                             §§push(this._cinemaFieldObject);
                                             if(!_loc7_)
                                             {
                                                §§push(§§pop().cinemaFieldObjectVo);
                                                if(_loc6_ || param1)
                                                {
                                                   §§push(this.cinemaProxy);
                                                   if(_loc6_)
                                                   {
                                                      §§push(§§pop().videosWatchedToday);
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr1225);
                                       }
                                       §§pop().viewsToday = §§pop();
                                       if(!(_loc7_ && Boolean(_loc2_)))
                                       {
                                          addr1170:
                                          §§push(this._cinemaFieldObject);
                                          if(!(_loc7_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop().cinemaFieldObjectVo);
                                             if(_loc7_ && Boolean(_loc2_))
                                             {
                                             }
                                             addr1222:
                                             §§pop().inMaintenance = this.cinemaProxy.inMaintenance;
                                             if(_loc6_)
                                             {
                                                §§goto(addr1225);
                                             }
                                          }
                                       }
                                       §§goto(addr1227);
                                    }
                                    addr1196:
                                    §§push(§§pop().disabledByAID);
                                    if(!_loc7_)
                                    {
                                       §§pop().disabled = §§pop();
                                       if(!_loc7_)
                                       {
                                          §§push(this._cinemaFieldObject);
                                          if(_loc7_ && Boolean(_loc2_))
                                          {
                                          }
                                       }
                                       §§goto(addr1227);
                                    }
                                    §§goto(addr1222);
                                 }
                                 §§push(this.cinemaProxy);
                                 if(!(_loc7_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr1196);
                                 }
                              }
                              §§goto(addr1222);
                              §§push(§§pop().cinemaFieldObjectVo);
                           }
                           §§push(param1 is CinemaFieldObject);
                        }
                        if(§§pop())
                        {
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              addr1106:
                              this._cinemaFieldObject = param1 as CinemaFieldObject;
                              if(_loc7_ && Boolean(_loc3_))
                              {
                              }
                              §§goto(addr1170);
                           }
                           §§goto(addr1118);
                        }
                        §§goto(addr1227);
                     }
                     addr295:
                     §§push(param1 is ExpansionFieldObject);
                     if(_loc6_)
                     {
                     }
                     addr946:
                     if(§§pop())
                     {
                        if(!_loc7_)
                        {
                           addr951:
                           this.planeProxy.addObject(param1 as PlaneObject);
                           addr949:
                           if(!(_loc7_ && Boolean(this)))
                           {
                              this._groundObjectList.push(param1 as PlaneObject);
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 addr975:
                                 sendNotification(ApplicationNotificationConstants.GROUND_GENERATE_TEXTURES_COMMAND,param1);
                                 if(_loc7_ && param1)
                                 {
                                 }
                              }
                              §§goto(addr1227);
                           }
                           addr1000:
                           sendNotification(ApplicationNotificationConstants.EVENTS_CHANGED);
                           if(!_loc7_)
                           {
                              addr1006:
                              §§push(param1 is IEmergencyInfrastructure);
                              if(!_loc7_)
                              {
                                 addr1011:
                                 if(§§pop())
                                 {
                                    if(!_loc7_)
                                    {
                                       addr1014:
                                       this._infrastructureInterfaceObjectsList.push(param1);
                                       if(_loc6_ || param1)
                                       {
                                       }
                                       §§goto(addr1170);
                                    }
                                    §§goto(addr1118);
                                 }
                                 §§push(param1 is InfrastructureBuildingFieldObject);
                                 if(_loc6_ || Boolean(_loc2_))
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc7_ && Boolean(this)))
                                       {
                                          this._infrastructureBuildingList.push(param1 as InfrastructureBuildingFieldObject);
                                          if(_loc6_)
                                          {
                                          }
                                          addr1065:
                                          this._activatorFieldObjectList.push(param1);
                                          if(_loc6_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr1076);
                                          }
                                          §§goto(addr1118);
                                       }
                                       §§goto(addr1227);
                                    }
                                    addr1057:
                                    §§push(param1 is ActivatorFieldObject);
                                    if(_loc6_)
                                    {
                                       addr1062:
                                       if(§§pop())
                                       {
                                          if(_loc6_)
                                          {
                                             §§goto(addr1065);
                                          }
                                          §§goto(addr1227);
                                       }
                                       §§goto(addr1076);
                                    }
                                 }
                                 §§goto(addr1076);
                              }
                              §§goto(addr1081);
                           }
                        }
                        §§goto(addr1145);
                     }
                     §§push(param1 is CitySquareFieldObject);
                     if(!_loc7_)
                     {
                        addr992:
                        if(§§pop())
                        {
                           if(!(_loc7_ && param1))
                           {
                              §§goto(addr1000);
                           }
                           §§goto(addr1014);
                        }
                        §§goto(addr1006);
                     }
                     §§goto(addr1076);
                  }
                  addr278:
                  (param1 as ProductionFieldObject).productionFieldObjectVo.currentRunningEventGFXId = this.eventProxy.currentRunningEventQuestGfxId;
                  addr272:
                  addr276:
                  if(!(_loc7_ && Boolean(_loc2_)))
                  {
                     addr287:
                     this._productionBuildingList.push(param1 as ProductionFieldObject);
                     if(_loc6_)
                     {
                        §§goto(addr295);
                     }
                     addr850:
                     this._needShopList.push(param1 as ShopFieldObject);
                     if(!_loc7_)
                     {
                        addr858:
                        §§push(param1 is ResidentialFieldObject);
                        if(!_loc7_)
                        {
                           addr863:
                           if(§§pop())
                           {
                              if(!(_loc7_ && param1))
                              {
                                 addr871:
                                 _loc5_ = param1 as ResidentialFieldObject;
                                 if(_loc6_)
                                 {
                                    this._needMatrixProxy.addResidential(_loc5_.residentialFieldObjectVo);
                                    if(_loc6_)
                                    {
                                    }
                                 }
                                 this._residentialList.push(_loc5_);
                              }
                           }
                           §§push(param1 is PlaneObject);
                           if(_loc6_ || Boolean(this))
                           {
                              §§push(§§pop());
                              if(_loc6_ || param1)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc7_)
                                    {
                                       addr910:
                                       §§pop();
                                       if(_loc6_ || param1)
                                       {
                                          addr918:
                                          §§push(param1 is StreetObject);
                                          if(!(_loc7_ && param1))
                                          {
                                             §§push(!§§pop());
                                             if(_loc6_)
                                             {
                                             }
                                             §§goto(addr1081);
                                          }
                                          §§goto(addr1076);
                                       }
                                       §§goto(addr295);
                                    }
                                 }
                                 §§push(§§pop());
                              }
                              if(§§pop())
                              {
                                 if(_loc7_)
                                 {
                                 }
                              }
                              §§goto(addr946);
                           }
                           §§goto(addr992);
                        }
                        §§pop();
                        if(!_loc7_)
                        {
                           addr938:
                           §§push(param1 is SquareObject);
                           if(_loc6_)
                           {
                              addr943:
                              §§push(!§§pop());
                              if(!_loc7_)
                              {
                                 §§goto(addr295);
                              }
                              §§goto(addr992);
                           }
                           §§goto(addr1011);
                        }
                        §§goto(addr1106);
                     }
                     §§goto(addr975);
                  }
                  addr742:
                  §§push(this.planeProxy);
                  if(!(_loc7_ && Boolean(this)))
                  {
                     addr751:
                     §§pop().addObject(param1 as PierObject);
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        _loc4_ = param1 as PierObject;
                        if(!(_loc7_ && Boolean(this)))
                        {
                           this._pierObjectList.push(_loc4_);
                           if(_loc6_)
                           {
                           }
                           addr820:
                           this._pathWalkProxy.pathwalkManager.terrain.setTileUsable(_loc4_.pierObjectVo.matrix3dCoordinates.x,_loc4_.pierObjectVo.matrix3dCoordinates.y,Terrain.TYPE_ALL_TERRAINS);
                           addr829:
                           §§push(param1 is ShopFieldObject);
                           if(_loc6_ || Boolean(this))
                           {
                              addr839:
                              if(§§pop())
                              {
                                 if(_loc6_)
                                 {
                                    addr842:
                                    this._needMatrixProxy.addShop(param1 as ShopFieldObject);
                                    if(!_loc7_)
                                    {
                                       §§goto(addr850);
                                    }
                                    §§goto(addr295);
                                 }
                                 §§goto(addr1057);
                              }
                              §§goto(addr858);
                           }
                           §§goto(addr1076);
                           addr814:
                           addr818:
                           addr817:
                           addr816:
                        }
                        §§push(this._pathWalkProxy);
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop().pathwalkManager);
                           if(_loc6_)
                           {
                              §§push(§§pop().terrain);
                              if(!_loc7_)
                              {
                                 §§push(_loc4_.pierObjectVo);
                                 if(!_loc7_)
                                 {
                                    §§pop().setTileUsable(§§pop().matrix3dCoordinates.x,_loc4_.pierObjectVo.matrix3dCoordinates.y,"walkable");
                                    if(_loc6_ || param1)
                                    {
                                       §§goto(addr814);
                                    }
                                    §§goto(addr829);
                                 }
                                 §§goto(addr820);
                              }
                              §§goto(addr818);
                           }
                           §§goto(addr817);
                        }
                        §§goto(addr816);
                     }
                     §§goto(addr1014);
                  }
                  §§goto(addr951);
               }
               §§push(param1 is ClientFieldObject);
               if(_loc6_ || Boolean(_loc3_))
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        this._clientFieldObjectsList.push(param1);
                        if(_loc6_)
                        {
                           §§push(param1 is BridgeFieldObject);
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              if(§§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    this._bridgeFieldObject = param1;
                                    if(_loc7_ && Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr938);
                                 }
                                 addr408:
                                 §§push(this.planeProxy);
                                 if(_loc6_ || Boolean(this))
                                 {
                                    §§pop().addObject(param1 as PlaneObject);
                                    if(!_loc7_)
                                    {
                                       _loc2_ = param1 as StreetObject;
                                       addr590:
                                       if(_loc6_ || Boolean(_loc3_))
                                       {
                                          this._streetObjectList.push(_loc2_);
                                          if(!(_loc7_ && Boolean(_loc3_)))
                                          {
                                             this._pathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
                                             if(!_loc7_)
                                             {
                                                §§push(this._pathWalkProxy);
                                                if(!_loc7_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!_loc7_)
                                                      {
                                                         §§push(_loc2_.streetObjectVo);
                                                         if(!_loc7_)
                                                         {
                                                            if(§§pop().configPlayfieldItemVo.driveable)
                                                            {
                                                               if(_loc6_ || Boolean(_loc3_))
                                                               {
                                                                  §§push(this._pathWalkProxy);
                                                                  if(_loc6_ || Boolean(_loc3_))
                                                                  {
                                                                     §§push(§§pop().pathwalkManager);
                                                                     if(!(_loc7_ && Boolean(this)))
                                                                     {
                                                                        §§push(§§pop().terrain);
                                                                        if(_loc6_ || Boolean(_loc3_))
                                                                        {
                                                                           §§pop().setTileUsable(_loc2_.planeObjectVo.matrix3dCoordinates.x,_loc2_.planeObjectVo.matrix3dCoordinates.y,"driveable");
                                                                           if(_loc6_)
                                                                           {
                                                                           }
                                                                        }
                                                                        addr546:
                                                                        §§pop().setTileUsable(_loc2_.planeObjectVo.matrix3dCoordinates.x,_loc2_.planeObjectVo.matrix3dCoordinates.y,"walkable");
                                                                        addr585:
                                                                        if(!(_loc7_ && Boolean(_loc2_)))
                                                                        {
                                                                           addr563:
                                                                           §§push(this._pathWalkProxy);
                                                                        }
                                                                        sendNotification(ApplicationNotificationConstants.GROUND_GENERATE_STREETS_TEXTURES_COMMAND,param1);
                                                                     }
                                                                     addr567:
                                                                     §§pop().terrain.setTileUsable(_loc2_.planeObjectVo.matrix3dCoordinates.x,_loc2_.planeObjectVo.matrix3dCoordinates.y,Terrain.TYPE_ALL_TERRAINS);
                                                                     if(!(_loc7_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§goto(addr585);
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         addr516:
                                                         if(§§pop().configPlayfieldItemVo.driveable)
                                                         {
                                                            if(!(_loc7_ && Boolean(_loc3_)))
                                                            {
                                                               §§push(this._pathWalkProxy);
                                                               if(_loc6_)
                                                               {
                                                                  §§push(§§pop().pathwalkManager);
                                                                  if(!(_loc7_ && param1))
                                                                  {
                                                                     §§push(§§pop().terrain);
                                                                     if(_loc6_ || Boolean(_loc3_))
                                                                     {
                                                                        §§goto(addr546);
                                                                     }
                                                                  }
                                                                  §§goto(addr567);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr563);
                                                      }
                                                   }
                                                }
                                                §§goto(addr567);
                                                §§push(§§pop().pathwalkManager);
                                             }
                                          }
                                          §§goto(addr516);
                                          §§push(_loc2_.streetObjectVo);
                                       }
                                       §§push(param1 is SquareObject);
                                       if(!_loc7_)
                                       {
                                          if(§§pop())
                                          {
                                             if(!(_loc7_ && Boolean(_loc2_)))
                                             {
                                                this._pathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
                                                if(_loc6_)
                                                {
                                                   addr620:
                                                   §§push(this.planeProxy);
                                                   if(_loc6_)
                                                   {
                                                      §§pop().addObject(param1 as PlaneObject);
                                                      if(!_loc7_)
                                                      {
                                                         this._squareObjectList.push(param1 as SquareObject);
                                                         if(_loc6_ || param1)
                                                         {
                                                            _loc3_ = param1 as SquareObject;
                                                            if(_loc6_)
                                                            {
                                                               §§push(this._pathWalkProxy);
                                                               if(!(_loc7_ && Boolean(_loc3_)))
                                                               {
                                                                  §§push(§§pop().pathwalkManager);
                                                                  if(!(_loc7_ && Boolean(_loc3_)))
                                                                  {
                                                                     addr691:
                                                                     §§push(§§pop().terrain);
                                                                     if(!_loc7_)
                                                                     {
                                                                        §§pop().setTileUsable(_loc3_.planeObjectVo.matrix3dCoordinates.x,_loc3_.planeObjectVo.matrix3dCoordinates.y,"walkable");
                                                                        if(!(_loc7_ && param1))
                                                                        {
                                                                           §§push(this._pathWalkProxy);
                                                                        }
                                                                     }
                                                                     §§pop().setTileUsable(_loc3_.planeObjectVo.matrix3dCoordinates.x,_loc3_.planeObjectVo.matrix3dCoordinates.y,Terrain.TYPE_ALL_TERRAINS);
                                                                     if(_loc6_ || Boolean(this))
                                                                     {
                                                                     }
                                                                  }
                                                                  addr690:
                                                                  §§goto(addr691);
                                                                  §§push(§§pop().terrain);
                                                               }
                                                               §§goto(addr690);
                                                               §§push(§§pop().pathwalkManager);
                                                            }
                                                            sendNotification(ApplicationNotificationConstants.GROUND_GENERATE_TEXTURES_COMMAND,param1);
                                                         }
                                                         §§goto(addr295);
                                                      }
                                                      §§goto(addr975);
                                                   }
                                                   §§goto(addr951);
                                                }
                                             }
                                             §§goto(addr1118);
                                          }
                                          §§push(param1 is PierObject);
                                          if(_loc6_)
                                          {
                                          }
                                          §§goto(addr858);
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc6_ || Boolean(this))
                                          {
                                          }
                                          §§goto(addr1227);
                                       }
                                       §§goto(addr820);
                                    }
                                    this._pathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
                                    if(!(_loc7_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr742);
                                    }
                                    §§goto(addr850);
                                 }
                                 §§goto(addr751);
                              }
                           }
                           §§goto(addr910);
                        }
                        §§goto(addr858);
                     }
                     §§goto(addr272);
                  }
                  §§push(param1 is ITimerInterest);
                  if(_loc6_)
                  {
                     if(§§pop())
                     {
                        if(!_loc7_)
                        {
                           this._timerList.push(param1);
                           if(_loc6_)
                           {
                           }
                           §§goto(addr287);
                        }
                     }
                     §§push(param1 is IGameObjectVo);
                     if(_loc6_ || Boolean(_loc2_))
                     {
                     }
                     addr196:
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                           this.configureBuildingFieldEventsListener(param1 as BillboardObject);
                           if(!_loc7_)
                           {
                              this._billboardList.push(param1 as BillboardObject);
                              if(!(_loc7_ && param1))
                              {
                                 §§push((param1 as BillboardObject).billboardObjectVo.hasEmergency());
                                 if(!_loc7_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc7_ && Boolean(_loc2_)))
                                       {
                                          (param1 as BillboardObject).invalidateAnimationSlotManager();
                                          if(_loc6_)
                                          {
                                          }
                                          §§goto(addr620);
                                       }
                                       §§goto(addr408);
                                    }
                                 }
                              }
                              addr395:
                              §§push(param1 is StreetObject);
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc7_)
                                    {
                                       §§goto(addr408);
                                    }
                                    §§goto(addr1011);
                                 }
                                 §§goto(addr590);
                              }
                              §§goto(addr295);
                           }
                           §§goto(addr949);
                        }
                        §§goto(addr272);
                     }
                     §§push(param1 is ProductionFieldObject);
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        if(§§pop())
                        {
                           if(!(_loc7_ && Boolean(_loc3_)))
                           {
                              §§push((param1 as ProductionFieldObject).productionFieldObjectVo);
                              if(!_loc7_)
                              {
                                 §§push(this.eventProxy);
                                 if(_loc6_)
                                 {
                                    §§pop().currentEventLocaleId = §§pop().currentRunningEventQuestLocaleId;
                                    if(!_loc7_)
                                    {
                                       §§goto(addr272);
                                    }
                                    §§goto(addr871);
                                 }
                                 §§goto(addr278);
                              }
                              §§goto(addr276);
                           }
                           §§goto(addr1081);
                        }
                        §§goto(addr295);
                     }
                  }
                  §§goto(addr858);
               }
               if(§§pop())
               {
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     §§push((param1 as IGameObjectVo).configPlayfieldItemVo.moveable);
                     if(_loc6_)
                     {
                        if(§§pop())
                        {
                           if(!_loc7_)
                           {
                              this._moveableList.push(param1);
                              if(_loc7_ && Boolean(_loc2_))
                              {
                              }
                              §§goto(addr1227);
                           }
                           §§goto(addr871);
                        }
                     }
                  }
                  §§goto(addr295);
               }
               §§push(param1 is IInteraction);
               if(_loc6_ || Boolean(_loc2_))
               {
                  if(§§pop())
                  {
                     if(!_loc7_)
                     {
                        this.configureInteratctiveListener(param1 as IInteraction);
                        if(_loc6_)
                        {
                           this._interactiveList.push(param1);
                           if(_loc6_ || param1)
                           {
                           }
                           §§goto(addr1065);
                        }
                        §§goto(addr918);
                     }
                     §§goto(addr295);
                  }
                  §§push(param1 is BillboardObject);
                  if(!_loc7_)
                  {
                     §§goto(addr196);
                  }
                  §§goto(addr943);
               }
               §§goto(addr839);
            }
            if(§§pop())
            {
               if(!_loc7_)
               {
                  this._expansionList.push(param1 as ExpansionFieldObject);
                  if(_loc6_)
                  {
                  }
                  §§goto(addr918);
               }
               §§goto(addr842);
            }
            §§push(param1 is DecorationFieldObject);
            if(_loc6_ || Boolean(_loc3_))
            {
               if(§§pop())
               {
                  if(!(_loc7_ && Boolean(this)))
                  {
                     this._decorationList.push(param1 as DecorationFieldObject);
                     if(_loc6_)
                     {
                     }
                     §§goto(addr1170);
                  }
                  §§goto(addr1076);
               }
               §§push(param1 is MysteryBuildingFieldObject);
               if(!_loc7_)
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(this)))
                     {
                        this.configureMysteryBuildingUnwrapEventsListener(param1 as MysteryBuildingFieldObject);
                        if(_loc6_ || Boolean(_loc2_))
                        {
                        }
                        §§goto(addr1227);
                     }
                     §§goto(addr1081);
                  }
                  §§push(param1 is BoulderFieldObject);
                  if(_loc6_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(!(_loc7_ && Boolean(this)))
                        {
                           this._boulderList.push(param1 as BoulderFieldObject);
                           if(_loc6_)
                           {
                              this.checkAndSetBoulderOutcome(param1 as BoulderFieldObject);
                              if(_loc6_)
                              {
                              }
                              §§goto(addr287);
                           }
                           §§goto(addr1065);
                        }
                        §§goto(addr1170);
                     }
                     §§goto(addr395);
                  }
                  §§goto(addr863);
               }
               §§goto(addr1062);
            }
            §§goto(addr858);
         }
         sendNotification(ApplicationNotificationConstants.INFRASTRUCTURE_FEATURE_STATUS_CHANGED);
         if(!_loc7_)
         {
            §§goto(addr1057);
         }
         §§goto(addr1145);
      }
      
      private function get eventProxy() : EventProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._ePro);
            if(_loc2_)
            {
               if(§§pop() == null)
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     this._ePro = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
                  }
               }
            }
            §§goto(addr46);
         }
         addr46:
         this._ePro;
         return §§pop();
      }
      
      public function removeObjectFromObjectList(param1:*) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:StreetObject = null;
         var _loc3_:Vector.<StreetObjectVo> = null;
         var _loc4_:StreetObjectVo = null;
         var _loc5_:StreetObject = null;
         var _loc6_:SquareObject = null;
         if(!_loc10_)
         {
            §§push(param1 is IObject3D);
            if(!_loc10_)
            {
               if(§§pop())
               {
                  if(!(_loc10_ && param1))
                  {
                     this._object3DList.splice(this._object3DList.indexOf(param1 as IObject3D),1);
                     if(_loc9_)
                     {
                        this.deconfigureObject3dListener(param1 as IObject3D);
                        if(_loc9_)
                        {
                        }
                        addr131:
                        this._clientFieldObjectsList.splice(this._clientFieldObjectsList.indexOf(param1),1);
                        if(_loc10_)
                        {
                        }
                        addr322:
                        this.deconfigureInteratctiveListener(param1 as IInteraction);
                        if(!(_loc10_ && Boolean(_loc2_)))
                        {
                           addr334:
                           this._interactiveList.splice(this._interactiveList.indexOf(param1),1);
                           if(!_loc10_)
                           {
                              addr344:
                              §§push(param1 is BillboardObject);
                              if(!_loc10_)
                              {
                                 addr349:
                                 if(§§pop())
                                 {
                                    if(_loc9_)
                                    {
                                       this._billboardList.splice(this._billboardList.indexOf(param1),1);
                                       if(_loc9_)
                                       {
                                       }
                                    }
                                    addr490:
                                    addr493:
                                    if(param1 is StreetObject)
                                    {
                                       if(_loc9_ || Boolean(_loc3_))
                                       {
                                          addr501:
                                          this.planeProxy.removeObject(param1 as PlaneObject);
                                       }
                                       addr507:
                                       _loc2_ = this._streetObjectList.splice(this._streetObjectList.indexOf(param1),1)[0];
                                       if(_loc9_)
                                       {
                                          §§push(_loc2_.streetObjectVo);
                                          if(!(_loc10_ && Boolean(_loc3_)))
                                          {
                                             §§push(Boolean(§§pop().configPlayfieldItemVo.driveable));
                                             if(_loc9_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc10_)
                                                   {
                                                   }
                                                }
                                                addr554:
                                                if(§§pop())
                                                {
                                                   if(_loc9_ || Boolean(this))
                                                   {
                                                   }
                                                   addr581:
                                                   _loc3_ = this.getSurroundingStreets(_loc2_.streetObjectVo);
                                                   for each(_loc4_ in _loc3_)
                                                   {
                                                      if(_loc4_.groundDTO)
                                                      {
                                                         _loc5_ = StreetObject(this.getPlaneObjectById(_loc4_.groundDTO.id));
                                                         if(_loc5_ != null)
                                                         {
                                                            if(!_loc10_)
                                                            {
                                                               sendNotification(ApplicationNotificationConstants.GROUND_GENERATE_STREETS_TEXTURES_COMMAND,_loc5_);
                                                            }
                                                         }
                                                      }
                                                   }
                                                }
                                                addr562:
                                                §§push(_loc2_.streetObjectVo);
                                                if(_loc9_ || Boolean(_loc2_))
                                                {
                                                   if(§§pop().configPlayfieldItemVo.driveable)
                                                   {
                                                      if(_loc9_)
                                                      {
                                                      }
                                                      §§goto(addr581);
                                                   }
                                                   §§push(_loc2_.streetObjectVo);
                                                }
                                             }
                                             §§pop();
                                             if(_loc10_ && Boolean(_loc2_))
                                             {
                                             }
                                             §§goto(addr562);
                                          }
                                          addr578:
                                          if(!§§pop().configPlayfieldItemVo.walkable)
                                          {
                                          }
                                          §§goto(addr581);
                                       }
                                       §§push(_loc2_.streetObjectVo);
                                       if(!_loc10_)
                                       {
                                          §§goto(addr554);
                                          §§push(Boolean(§§pop().configPlayfieldItemVo.walkable));
                                       }
                                       §§goto(addr578);
                                    }
                                    §§push(param1 is SquareObject);
                                    if(!(_loc10_ && param1))
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc9_)
                                          {
                                             _loc6_ = param1 as SquareObject;
                                             §§push(_loc6_.squareObjectVo);
                                             if(_loc9_)
                                             {
                                                §§push(Boolean(§§pop().configPlayfieldItemVo.driveable));
                                                if(_loc9_ || Boolean(_loc2_))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc10_ && Boolean(_loc2_)))
                                                      {
                                                         §§pop();
                                                         addr684:
                                                         if(_loc9_ || Boolean(this))
                                                         {
                                                            addr693:
                                                            §§push(_loc6_.squareObjectVo);
                                                            if(!_loc10_)
                                                            {
                                                               §§push(Boolean(§§pop().configPlayfieldItemVo.walkable));
                                                            }
                                                            if(§§pop().configPlayfieldItemVo.driveable)
                                                            {
                                                               if(_loc10_)
                                                               {
                                                               }
                                                            }
                                                            §§push(_loc6_.squareObjectVo);
                                                         }
                                                         §§push(_loc6_.squareObjectVo);
                                                         if(!(_loc10_ && param1))
                                                         {
                                                            §§goto(addr693);
                                                         }
                                                      }
                                                   }
                                                }
                                                if(§§pop())
                                                {
                                                   if(_loc10_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr684);
                                             }
                                             if(§§pop().configPlayfieldItemVo.walkable)
                                             {
                                                if(_loc9_)
                                                {
                                                }
                                                addr718:
                                                this._squareObjectList.splice(this._squareObjectList.indexOf(param1),1);
                                             }
                                             this.planeProxy.removeObject(param1 as PlaneObject);
                                             if(_loc9_ || Boolean(_loc2_))
                                             {
                                                §§goto(addr718);
                                             }
                                          }
                                          §§goto(addr739);
                                       }
                                       §§push(param1 is PierObject);
                                       if(_loc9_ || Boolean(this))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc9_)
                                             {
                                                addr739:
                                                this._pierObjectList.splice(this._pierObjectList.indexOf(param1),1);
                                                if(!(_loc10_ && Boolean(this)))
                                                {
                                                   addr754:
                                                   §§push(param1 is PlaneObject);
                                                   if(!_loc10_)
                                                   {
                                                      §§push(§§pop());
                                                      if(!_loc10_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc9_ || Boolean(_loc3_))
                                                            {
                                                               §§pop();
                                                               if(_loc9_ || param1)
                                                               {
                                                                  §§push(param1 is StreetObject);
                                                                  if(!(_loc10_ && Boolean(this)))
                                                                  {
                                                                     §§push(!§§pop());
                                                                     if(_loc9_)
                                                                     {
                                                                     }
                                                                     addr872:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc9_)
                                                                        {
                                                                           this._infrastructureInterfaceObjectsList.splice(this._infrastructureInterfaceObjectsList.indexOf(param1),1);
                                                                           if(_loc10_ && Boolean(this))
                                                                           {
                                                                           }
                                                                           this._activatorFieldObjectList.splice(this._activatorFieldObjectList.indexOf(param1),1);
                                                                           §§goto(addr937);
                                                                        }
                                                                     }
                                                                     §§push(param1 is InfrastructureBuildingFieldObject);
                                                                     if(_loc9_)
                                                                     {
                                                                     }
                                                                  }
                                                                  addr929:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc9_ || Boolean(this))
                                                                     {
                                                                     }
                                                                     §§goto(addr937);
                                                                  }
                                                                  §§goto(addr954);
                                                               }
                                                            }
                                                            addr826:
                                                            if(§§pop())
                                                            {
                                                               if(_loc9_ || Boolean(_loc2_))
                                                               {
                                                                  this.planeProxy.removeObject(param1 as PlaneObject);
                                                                  if(_loc9_ || param1)
                                                                  {
                                                                     this._groundObjectList.splice(this._groundObjectList.indexOf(param1),1);
                                                                     if(_loc9_ || Boolean(_loc2_))
                                                                     {
                                                                     }
                                                                     §§goto(addr954);
                                                                  }
                                                                  §§goto(addr937);
                                                               }
                                                            }
                                                            §§push(param1 is IEmergencyInfrastructure);
                                                            if(_loc9_ || param1)
                                                            {
                                                               §§goto(addr872);
                                                            }
                                                            §§goto(addr929);
                                                         }
                                                         §§push(§§pop());
                                                      }
                                                      if(§§pop())
                                                      {
                                                         if(_loc10_ && Boolean(_loc3_))
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr826);
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(!_loc10_)
                                                      {
                                                         this._infrastructureBuildingList.splice(this._infrastructureBuildingList.indexOf(param1),1);
                                                         if(_loc10_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr937);
                                                   }
                                                   addr919:
                                                   §§push(param1 is ActivatorFieldObject);
                                                   if(!(_loc10_ && Boolean(_loc2_)))
                                                   {
                                                      §§goto(addr929);
                                                   }
                                                   §§goto(addr957);
                                                }
                                                sendNotification(ApplicationNotificationConstants.INFRASTRUCTURE_FEATURE_STATUS_CHANGED);
                                                if(!(_loc10_ && Boolean(_loc2_)))
                                                {
                                                   §§goto(addr919);
                                                }
                                                addr937:
                                                if(_loc9_)
                                                {
                                                   addr954:
                                                   addr957:
                                                   if(param1 is CinemaFieldObject)
                                                   {
                                                      if(_loc9_ || Boolean(_loc2_))
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr968);
                                                }
                                                this._cinemaFieldObject = null;
                                                addr968:
                                                return;
                                             }
                                             §§goto(addr954);
                                          }
                                          §§goto(addr754);
                                       }
                                       addr818:
                                       §§push(!§§pop());
                                       if(!(_loc10_ && Boolean(this)))
                                       {
                                          §§goto(addr826);
                                       }
                                       §§goto(addr872);
                                    }
                                    §§pop();
                                    if(!(_loc10_ && param1))
                                    {
                                       §§push(param1 is SquareObject);
                                       if(_loc9_ || param1)
                                       {
                                          §§goto(addr818);
                                       }
                                       §§goto(addr826);
                                    }
                                    §§goto(addr872);
                                 }
                                 addr374:
                                 §§push(param1 is MysteryBuildingFieldObject);
                                 if(_loc9_)
                                 {
                                 }
                              }
                              if(§§pop())
                              {
                                 if(_loc9_ || Boolean(_loc2_))
                                 {
                                 }
                                 addr427:
                                 §§push(param1 is ExpansionFieldObject);
                                 if(!(_loc10_ && param1))
                                 {
                                    addr437:
                                    if(§§pop())
                                    {
                                       if(!_loc10_)
                                       {
                                          addr440:
                                          this._expansionList.splice(this._expansionList.indexOf(param1),1);
                                          if(_loc10_ && Boolean(_loc2_))
                                          {
                                          }
                                          §§goto(addr501);
                                       }
                                       this._boulderList.splice(this._boulderList.indexOf(param1),1);
                                       addr468:
                                       if(!(_loc10_ && param1))
                                       {
                                          §§goto(addr490);
                                       }
                                       §§goto(addr507);
                                    }
                                    §§push(param1 is BoulderFieldObject);
                                    if(_loc9_ || Boolean(_loc3_))
                                    {
                                       addr465:
                                       if(§§pop())
                                       {
                                          if(!_loc10_)
                                          {
                                             §§goto(addr468);
                                          }
                                          §§goto(addr501);
                                       }
                                       §§goto(addr490);
                                    }
                                 }
                                 §§goto(addr493);
                              }
                              addr394:
                              §§push(param1 is ShopFieldObject);
                              if(_loc10_ && param1)
                              {
                              }
                              §§goto(addr490);
                           }
                           addr387:
                           this.deconfigureMysteryBuildingUnwrapEventsListener(param1 as MysteryBuildingFieldObject);
                           if(!_loc10_)
                           {
                              §§goto(addr394);
                           }
                           §§goto(addr501);
                        }
                        this.deconfigureBuildingFieldEventsListener(param1 as BillboardObject);
                        if(_loc9_ || param1)
                        {
                           §§goto(addr374);
                        }
                        §§goto(addr387);
                     }
                     addr412:
                     this._needShopList.splice(this._needShopList.indexOf(param1),1);
                     if(!(_loc10_ && Boolean(this)))
                     {
                        §§goto(addr427);
                     }
                     §§goto(addr490);
                  }
                  §§push(param1 is BridgeFieldObject);
                  if(_loc9_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc10_ && param1))
                        {
                           this._bridgeFieldObject = null;
                           if(_loc9_)
                           {
                           }
                           §§goto(addr501);
                        }
                     }
                     addr159:
                     §§push(param1 is ProductionFieldObject);
                     if(_loc9_ || Boolean(this))
                     {
                        if(§§pop())
                        {
                           if(_loc9_ || Boolean(this))
                           {
                              this._productionBuildingList.splice(this._productionBuildingList.indexOf(param1),1);
                              if(_loc9_ || Boolean(this))
                              {
                              }
                              addr314:
                              §§push(param1 is IInteraction);
                              if(!_loc10_)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc10_)
                                    {
                                       §§goto(addr322);
                                    }
                                    §§goto(addr507);
                                 }
                                 §§goto(addr344);
                              }
                              §§goto(addr349);
                           }
                           §§goto(addr387);
                        }
                        §§push(param1 is ResidentialFieldObject);
                        if(!_loc10_)
                        {
                           addr197:
                           if(§§pop())
                           {
                              if(_loc9_ || Boolean(_loc3_))
                              {
                                 addr205:
                                 this._residentialList.splice(this._residentialList.indexOf(param1),1);
                                 if(!(_loc10_ && Boolean(_loc2_)))
                                 {
                                    addr222:
                                    this._needMatrixProxy.removeResidential((param1 as ResidentialFieldObject).residentialFieldObjectVo);
                                    if(_loc9_ || param1)
                                    {
                                    }
                                    §§goto(addr344);
                                 }
                                 §§goto(addr412);
                              }
                              §§goto(addr440);
                           }
                           §§push(param1 is IGameObject);
                           if(_loc9_)
                           {
                              if(§§pop())
                              {
                                 if(_loc9_)
                                 {
                                    addr242:
                                    §§push((param1 as IGameObject).gameObjectVo);
                                    if(!(_loc10_ && Boolean(_loc2_)))
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc9_ || Boolean(_loc3_))
                                          {
                                          }
                                          §§goto(addr334);
                                       }
                                    }
                                    addr267:
                                    §§push(§§pop().configPlayfieldItemVo);
                                    if(!_loc10_)
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc10_ && param1))
                                          {
                                             addr278:
                                             §§push((param1 as IGameObject).gameObjectVo.configPlayfieldItemVo);
                                          }
                                          §§goto(addr507);
                                       }
                                    }
                                    §§push(§§pop().moveable);
                                    if(_loc10_ && Boolean(this))
                                    {
                                    }
                                 }
                                 §§goto(addr349);
                              }
                              §§goto(addr314);
                           }
                           if(§§pop())
                           {
                              if(!(_loc10_ && Boolean(_loc3_)))
                              {
                                 this._moveableList.splice(this._moveableList.indexOf(param1),1);
                                 if(_loc9_ || Boolean(this))
                                 {
                                 }
                                 §§goto(addr427);
                              }
                              §§goto(addr412);
                           }
                           §§goto(addr314);
                        }
                        §§goto(addr437);
                     }
                     §§goto(addr490);
                  }
                  §§goto(addr465);
               }
               §§push(param1 is ShopFieldObject);
               if(!_loc10_)
               {
                  if(§§pop())
                  {
                     if(!_loc10_)
                     {
                        §§push(this._needMatrixProxy);
                        if(_loc9_ || Boolean(this))
                        {
                           §§pop().removeShop(param1 as ShopFieldObject);
                           if(_loc10_ && param1)
                           {
                           }
                           §§goto(addr278);
                        }
                        §§goto(addr222);
                     }
                     §§goto(addr322);
                  }
                  §§push(param1 is DecorationFieldObject);
                  if(_loc9_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(_loc9_)
                        {
                           this._decorationList.splice(this._decorationList.indexOf(param1),1);
                           if(_loc10_ && Boolean(_loc3_))
                           {
                           }
                           §§goto(addr242);
                        }
                        §§goto(addr205);
                     }
                     §§push(param1 is ClientFieldObjectVo);
                     if(_loc9_ || Boolean(_loc3_))
                     {
                        if(§§pop())
                        {
                           if(!_loc10_)
                           {
                              §§goto(addr131);
                           }
                           §§goto(addr440);
                        }
                        §§goto(addr159);
                     }
                     §§goto(addr349);
                  }
                  §§goto(addr490);
               }
               §§goto(addr197);
            }
            if(§§pop())
            {
               if(_loc9_ || Boolean(this))
               {
                  §§goto(addr412);
               }
               §§goto(addr437);
            }
            §§goto(addr427);
         }
         §§push((param1 as IGameObject).gameObjectVo);
         if(_loc9_)
         {
            §§goto(addr267);
         }
         §§goto(addr278);
      }
      
      private function checkAndSetBoulderOutcome(param1:BoulderFieldObject) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:PhaseDTO = null;
         var _loc3_:ConfigPhaseDTO = null;
         var _loc4_:ConfigOutputDTO = null;
         if(_loc9_)
         {
            if(param1.boulderObjectVo.activePhases.length > 0)
            {
            }
            §§goto(addr215);
         }
         for each(_loc2_ in param1.boulderObjectVo.activePhases)
         {
            if(!(_loc10_ && Boolean(param1)))
            {
               if(_loc2_.config.phaseType != ServerPhaseTypes.DESTRUCTIONPHASE_REMOVE_BOULDER)
               {
                  continue;
               }
               if(_loc10_ && Boolean(_loc2_))
               {
               }
               addr70:
               §§push(param1.boulderObjectVo);
               if(!(_loc10_ && Boolean(_loc2_)))
               {
                  if(§§pop().boulderVo.currentOutput)
                  {
                     if(!_loc10_)
                     {
                        addr84:
                        _loc3_ = new ConfigPhaseDTO(null);
                        if(_loc9_)
                        {
                           _loc3_.listEntryOutputs = param1.boulderObjectVo.boulderVo.currentOutput;
                           if(_loc9_ || Boolean(_loc2_))
                           {
                              var _loc7_:int = 0;
                              if(!_loc10_)
                              {
                                 for each(_loc4_ in _loc3_.listEntryOutputs)
                                 {
                                    §§push(_loc4_.type);
                                    if(_loc9_)
                                    {
                                       §§push(ServerOutputConstants.GOOD);
                                       if(_loc9_)
                                       {
                                          if(§§pop() == §§pop())
                                          {
                                             if(!(_loc9_ || Boolean(param1)))
                                             {
                                                continue;
                                             }
                                             _loc4_.goodConfig = this._gameConfigProxy.config.goods[_loc4_.configId];
                                             if(!(_loc10_ && Boolean(_loc2_)))
                                             {
                                                continue;
                                             }
                                          }
                                          else
                                          {
                                             §§push(_loc4_.type);
                                          }
                                          addr171:
                                          _loc4_.resourceConfig = this._gameConfigProxy.config.resources[_loc4_.configId];
                                          continue;
                                       }
                                       addr163:
                                       if(§§pop() != §§pop())
                                       {
                                          continue;
                                       }
                                       if(!(_loc9_ || Boolean(this)))
                                       {
                                          continue;
                                       }
                                       §§goto(addr171);
                                    }
                                    §§goto(addr163);
                                    §§push(ServerOutputConstants.RESOURCE);
                                 }
                              }
                              if(_loc9_ || Boolean(_loc2_))
                              {
                              }
                           }
                           param1.boulderObjectVo.informationFloaterPhase = _loc3_;
                        }
                        break;
                     }
                  }
                  else
                  {
                     §§push(param1.boulderObjectVo);
                  }
                  addr210:
                  break;
               }
               §§pop().informationFloaterPhase = new ConfigPhaseDTO(null);
               §§goto(addr210);
            }
            if(_loc2_.expirationTime <= 0)
            {
               continue;
            }
            if(_loc9_)
            {
               §§goto(addr70);
            }
            §§goto(addr84);
         }
         addr215:
         param1.invalidateIconStateManager();
      }
      
      private function configureInteratctiveListener(param1:IInteraction) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            param1.addEventListener(InteractiveObjectEvent.ON_INTERACTIVEVALUE_CHECK,this.onInteractiveValueCheck);
            if(!(_loc2_ && _loc2_))
            {
               param1.addEventListener(InteractiveObjectEvent.ON_INTERACTIVE_CLICK,this.onInteractiveClick);
               if(_loc3_)
               {
                  param1.addEventListener(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOUT,this.onInteractiveRollOut);
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr75);
         }
         param1.addEventListener(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOVER,this.onInteractiveRollOver);
         addr75:
      }
      
      private function deconfigureInteratctiveListener(param1:IInteraction) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            param1.removeEventListener(InteractiveObjectEvent.ON_INTERACTIVEVALUE_CHECK,this.onInteractiveValueCheck);
            if(_loc3_)
            {
            }
            §§goto(addr70);
         }
         param1.removeEventListener(InteractiveObjectEvent.ON_INTERACTIVE_CLICK,this.onInteractiveClick);
         if(!_loc2_)
         {
            param1.removeEventListener(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOUT,this.onInteractiveRollOut);
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr70);
         }
         param1.removeEventListener(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOVER,this.onInteractiveRollOver);
         addr70:
      }
      
      private function configureBuildingFieldEventsListener(param1:IInteraction) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            param1.addEventListener(BuildingObjectEvent.OFFSET_CHANGED,this.onBuildingOffsetChanged);
         }
      }
      
      private function deconfigureBuildingFieldEventsListener(param1:IInteraction) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            param1.removeEventListener(BuildingObjectEvent.OFFSET_CHANGED,this.onBuildingOffsetChanged);
         }
      }
      
      private function configureMysteryBuildingUnwrapEventsListener(param1:MysteryBuildingFieldObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            param1.addEventListener(BuildingObjectEvent.MYSTERY_UNWRAP_PROGRESS_CHANGED,this.onMysteryBuildingUnwrapChanged);
         }
      }
      
      private function deconfigureMysteryBuildingUnwrapEventsListener(param1:MysteryBuildingFieldObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            param1.removeEventListener(BuildingObjectEvent.MYSTERY_UNWRAP_PROGRESS_CHANGED,this.onMysteryBuildingUnwrapChanged);
         }
      }
      
      private function configureObject3dListener(param1:IObject3D) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            param1.addEventListener(Object3dEvent.ON_POSITION_UPDATE,this.onObject3dPositionUpdate);
         }
      }
      
      private function deconfigureObject3dListener(param1:IObject3D) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            param1.removeEventListener(Object3dEvent.ON_POSITION_UPDATE,this.onObject3dPositionUpdate);
         }
      }
      
      private function onInteractiveRollOver(param1:InteractiveObjectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._playfieldInteractiveProxy.setRollOverObjectAndEvent(param1.data as IInteraction,param1.iconEvent);
         }
      }
      
      private function onInteractiveRollOut(param1:InteractiveObjectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(this._playfieldInteractiveProxy);
            if(!(_loc3_ && Boolean(param1)))
            {
               §§pop().setRollOverObjectAndEvent(null,false);
               if(_loc2_ || _loc2_)
               {
                  §§push(this._playfieldInteractiveProxy);
               }
            }
            §§pop().setRollOutObjectAndEvent(param1.data as IInteraction,param1.iconEvent);
         }
      }
      
      public function onInteractiveClick(param1:InteractiveObjectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._playfieldInteractiveProxy.clickObject = param1.data as IInteraction;
         }
      }
      
      private function onInteractiveValueCheck(param1:InteractiveObjectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            sendNotification(ApplicationNotificationConstants.WARN_USER,null);
         }
      }
      
      private function onBuildingOffsetChanged(param1:BuildingObjectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.FIELD_UPDATE_SINGLE_POSITION,param1.data);
         }
      }
      
      private function onMysteryBuildingUnwrapChanged(param1:BuildingObjectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.END_MYSTERYBUILDING_UNWRAP,param1.data);
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr30);
         }
         this.onWhiteBlendAnimation();
         addr30:
      }
      
      private function onWhiteBlendAnimation() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            sendNotification(ApplicationNotificationConstants.ANIMATION_WHITE_BLEND_IN);
            if(!_loc1_)
            {
               sendNotification(ApplicationNotificationConstants.ANIMATION_WHITE_BLEND_OUT);
            }
         }
      }
      
      private function onObject3dPositionUpdate(param1:Object3dEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.FIELD_UPDATE_SINGLE_POSITION,param1.target);
         }
      }
      
      public function get timerList() : Vector.<ITimerInterest>
      {
         return this._timerList;
      }
      
      public function get streetObjectList() : Vector.<StreetObject>
      {
         return this._streetObjectList;
      }
      
      public function get pierObjectList() : Vector.<PierObject>
      {
         return this._pierObjectList;
      }
      
      public function getStreetObjectByVo(param1:StreetObjectVo) : StreetObject
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:StreetObject = null;
         var _loc3_:int = 0;
         for each(_loc2_ in this._streetObjectList)
         {
            if(_loc6_)
            {
               if(_loc2_.streetObjectVo == param1)
               {
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
      
      public function objectAtIsPlaneObjOrFree(param1:Cuboid) : Boolean
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:IGameObjectVo = null;
         if(!_loc7_)
         {
            param1.traceMe();
         }
         var _loc2_:* = true;
         var _loc4_:int = 0;
         var _loc5_:* = this.getGameObjectsByCuboid(param1);
         while(true)
         {
            for each(_loc3_ in _loc5_)
            {
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§push(_loc3_ == null);
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     §§push(§§pop());
                     if(!_loc7_)
                     {
                        if(!§§pop())
                        {
                           if(_loc6_)
                           {
                           }
                           break;
                        }
                        addr79:
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                           §§pop();
                           if(!(_loc6_ || Boolean(param1)))
                           {
                              continue;
                           }
                        }
                        break;
                     }
                     addr111:
                     if(!§§pop())
                     {
                        §§push(false);
                        break;
                     }
                     if(_loc6_)
                     {
                        addr114:
                        §§push(true);
                        if(!(_loc6_ || _loc2_))
                        {
                           break;
                        }
                        _loc2_ = §§pop();
                        if(_loc7_)
                        {
                           continue;
                        }
                     }
                     continue;
                  }
                  §§pop();
                  if(!(_loc7_ && _loc2_))
                  {
                     §§push(_loc3_ is PlaneObjectVo);
                     if(_loc6_)
                     {
                        §§goto(addr79);
                     }
                     addr96:
                     §§push(§§pop());
                     if(!(_loc7_ && _loc2_))
                     {
                        §§goto(addr111);
                     }
                     break;
                  }
                  §§goto(addr114);
               }
               §§push(_loc3_.configPlayfieldItemVo.destroyable);
               if(_loc6_)
               {
                  §§goto(addr96);
               }
               break;
            }
            return _loc2_;
         }
         return §§pop();
      }
      
      public function get boulderList() : Vector.<BoulderFieldObject>
      {
         return this._boulderList;
      }
      
      public function get billboardList() : Vector.<BillboardObject>
      {
         return this._billboardList;
      }
      
      public function get expansionList() : Vector.<ExpansionFieldObject>
      {
         return this._expansionList;
      }
      
      public function get needShopList() : Vector.<ShopFieldObject>
      {
         return this._needShopList;
      }
      
      public function get squareObjectList() : Vector.<SquareObject>
      {
         return this._squareObjectList;
      }
      
      public function get residentialList() : Vector.<ResidentialFieldObject>
      {
         return this._residentialList;
      }
      
      public function getCitySquare() : CitySquareFieldObject
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:BillboardObject = null;
         for each(_loc1_ in this._billboardList)
         {
            if(!_loc5_)
            {
               if(_loc1_ is CitySquareFieldObject)
               {
                  if(!_loc5_)
                  {
                     return _loc1_ as CitySquareFieldObject;
                  }
               }
            }
         }
         return null;
      }
      
      public function getTownHall() : TownHallFieldObject
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:BillboardObject = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this._activatorFieldObjectList)
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               if(_loc1_ is TownHallFieldObject)
               {
                  if(_loc4_)
                  {
                     return _loc1_ as TownHallFieldObject;
                  }
               }
            }
         }
         return null;
      }
      
      public function getAcademyList() : Vector.<AcademyFieldObject>
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:BillboardObject = null;
         var _loc1_:Vector.<AcademyFieldObject> = new Vector.<AcademyFieldObject>();
         for each(_loc2_ in this._billboardList)
         {
            if(!_loc6_)
            {
               if(_loc2_ is AcademyFieldObject)
               {
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     _loc1_.push(_loc2_ as AcademyFieldObject);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function getCurrentActivatorFieldObject() : ActivatorFieldObject
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._activatorFieldObjectList == null)
            {
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr64);
            }
            if(this._activatorFieldObjectList.length > 0)
            {
               if(!_loc2_)
               {
                  return this._activatorFieldObjectList[0];
               }
            }
            addr64:
            return §§pop();
            §§push(null);
         }
         §§push(null);
         if(_loc1_ || _loc1_)
         {
            return §§pop();
         }
         §§goto(addr64);
      }
      
      private function getSurroundingStreets(param1:StreetObjectVo) : Vector.<StreetObjectVo>
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:* = NaN;
         var _loc4_:* = NaN;
         var _loc2_:Vector.<StreetObjectVo> = new Vector.<StreetObjectVo>();
         if(!_loc5_)
         {
            §§push(param1.matrix3dCoordinates.x + 1);
            if(_loc6_)
            {
               _loc3_ = §§pop();
               if(_loc6_)
               {
                  §§push(param1.matrix3dCoordinates.y);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     _loc4_ = §§pop();
                     if(_loc5_)
                     {
                     }
                     addr243:
                     §§push(param1.matrix3dCoordinates.x);
                     if(!_loc5_)
                     {
                        addr249:
                        _loc3_ = §§pop();
                        if(_loc6_ || Boolean(param1))
                        {
                           addr257:
                           §§push(param1.matrix3dCoordinates.y - 1);
                           if(_loc5_)
                           {
                           }
                        }
                        §§goto(addr272);
                     }
                     §§goto(addr264);
                  }
                  addr264:
                  _loc4_ = §§pop();
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§goto(addr272);
                  }
                  addr272:
                  addr291:
                  addr289:
                  if(this.getGameObjectByCuboid(new Cuboid(_loc3_,_loc4_,0,1,1,1)) is StreetObjectVo)
                  {
                     if(_loc6_)
                     {
                        addr294:
                        _loc2_.push(this.getGameObjectByCuboid(new Cuboid(_loc3_,_loc4_,0,1,1,1)));
                     }
                  }
                  return _loc2_;
                  §§push(§§pop());
               }
               §§push(this.getGameObjectByCuboid(new Cuboid(_loc3_,_loc4_,0,1,1,1)));
               if(_loc6_)
               {
                  §§push(§§pop() is StreetObjectVo);
                  if(!_loc5_)
                  {
                     if(§§pop())
                     {
                        if(!_loc5_)
                        {
                           _loc2_.push(this.getGameObjectByCuboid(new Cuboid(_loc3_,_loc4_,0,1,1,1)));
                           if(_loc6_)
                           {
                           }
                           addr200:
                           §§push(this.getGameObjectByCuboid(new Cuboid(_loc3_,_loc4_,0,1,1,1)));
                           if(_loc6_)
                           {
                              addr212:
                              §§push(§§pop() is StreetObjectVo);
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc6_ || Boolean(param1))
                                    {
                                       _loc2_.push(this.getGameObjectByCuboid(new Cuboid(_loc3_,_loc4_,0,1,1,1)));
                                       if(_loc5_)
                                       {
                                       }
                                    }
                                    §§goto(addr294);
                                 }
                                 §§goto(addr243);
                              }
                           }
                        }
                        §§goto(addr257);
                     }
                     §§push(param1.matrix3dCoordinates.x - 1);
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                        if(_loc6_)
                        {
                           _loc3_ = §§pop();
                           if(_loc6_ || Boolean(this))
                           {
                              §§push(param1.matrix3dCoordinates.y);
                              if(_loc6_)
                              {
                              }
                              §§goto(addr249);
                           }
                           §§goto(addr200);
                        }
                     }
                     _loc4_ = §§pop();
                     if(!_loc5_)
                     {
                        §§push(this.getGameObjectByCuboid(new Cuboid(_loc3_,_loc4_,0,1,1,1)));
                        if(_loc6_)
                        {
                           §§push(§§pop() is StreetObjectVo);
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              if(§§pop())
                              {
                                 if(_loc6_)
                                 {
                                    _loc2_.push(this.getGameObjectByCuboid(new Cuboid(_loc3_,_loc4_,0,1,1,1)));
                                    if(_loc5_ && Boolean(this))
                                    {
                                    }
                                 }
                                 §§goto(addr249);
                              }
                              §§push(param1.matrix3dCoordinates.x);
                              if(_loc6_ || Boolean(_loc2_))
                              {
                                 _loc3_ = §§pop();
                                 if(_loc6_ || Boolean(param1))
                                 {
                                 }
                                 §§goto(addr243);
                              }
                              §§goto(addr249);
                           }
                        }
                        §§goto(addr212);
                     }
                     §§goto(addr257);
                  }
                  §§goto(addr291);
               }
               §§goto(addr289);
            }
            addr192:
            _loc4_ = §§pop();
            if(_loc6_ || Boolean(param1))
            {
               §§goto(addr200);
            }
            §§goto(addr243);
         }
         §§push(param1.matrix3dCoordinates.y + 1);
         if(_loc6_)
         {
            §§goto(addr192);
         }
         §§goto(addr243);
      }
      
      public function get productionBuildingList() : Vector.<ProductionFieldObject>
      {
         return this._productionBuildingList;
      }
      
      public function get infrastructureBuildingList() : Vector.<InfrastructureBuildingFieldObject>
      {
         return this._infrastructureBuildingList;
      }
      
      public function getInfrastructureBuildingByDepartmentTag(param1:String) : Vector.<InfrastructureBuildingFieldObject>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:InfrastructureBuildingFieldObject = null;
         var _loc2_:Vector.<InfrastructureBuildingFieldObject> = new Vector.<InfrastructureBuildingFieldObject>();
         for each(_loc3_ in this._infrastructureBuildingList)
         {
            if(_loc7_)
            {
               if(_loc3_.emergencyFieldObjectVo.department.indexOf(param1) != -1)
               {
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     _loc2_.push(_loc3_);
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function get infrastructureInterfaceObjectsList() : Vector.<IEmergencyInfrastructure>
      {
         return this._infrastructureInterfaceObjectsList;
      }
      
      public function getBridge() : BridgeFieldObject
      {
         return this._bridgeFieldObject;
      }
      
      public function get playfieldSwitchObjects() : Vector.<PlayfieldSwitchFieldObject>
      {
         return this._playfieldSwitchObjectList;
      }
      
      public function get cinemaFieldObject() : CinemaFieldObject
      {
         return this._cinemaFieldObject;
      }
      
      private function get cinemaProxy() : CinemaProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._cP);
            if(!(_loc1_ && _loc1_))
            {
               if(!§§pop())
               {
                  if(!_loc1_)
                  {
                     this._cP = facade.retrieveProxy(CinemaProxy.NAME) as CinemaProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._cP;
         return §§pop();
      }
      
      public function get clientFieldObjectsList() : Vector.<ClientFieldObject>
      {
         return this._clientFieldObjectsList;
      }
      
      private function get planeProxy() : PlaneProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._planeProxy);
            if(_loc2_ || _loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr49:
               §§push(this._planeProxy);
            }
            return §§pop();
         }
         this._planeProxy = facade.retrieveProxy(PlaneProxy.NAME) as PlaneProxy;
         §§goto(addr49);
      }
   }
}

