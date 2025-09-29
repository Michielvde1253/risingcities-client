package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.DisplayObject;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.constants.ServerRestrictionConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardAssetsReferenceHolder;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBasementViewManager;
   import net.bigpoint.util.RandomUtilities;
   import net.bigpoint.util.RenderHelper;
   
   public class BasementViewManager implements IBasementViewManager
   {
      protected var _billboardObjVo:BillboardObjectVo;
      
      private var _billboardContainer:SmartObjectContainer;
      
      protected var _basementAsset:*;
      
      private var _currentNormalAsset:DisplayObject;
      
      private var _currentBasememtAsset:DisplayObject;
      
      private var _assetReferences:BillboardAssetsReferenceHolder;
      
      private var _mainAssetSource:*;
      
      private var _isDirty:Boolean;
      
      private var _inBasementView:Boolean;
      
      protected var _basementAssetAvailable:Boolean;
      
      protected var _dimensionRect:Rectangle;
      
      private var _mainAssetChanged:Boolean;
      
      public function BasementViewManager()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      private static function checkLabel(param1:MovieClip, param2:String) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:FrameLabel = null;
         var _loc4_:int = 0;
         while(_loc4_ < param1.currentLabels.length)
         {
            _loc3_ = param1.currentLabels[_loc4_];
            if(_loc5_ || Boolean(param1))
            {
               if(_loc3_.name == param2)
               {
                  if(!_loc6_)
                  {
                     return true;
                  }
                  continue;
               }
            }
            _loc4_++;
         }
         return false;
      }
      
      public function prepareBasementViewManager(param1:BillboardObjectVo, param2:SmartObjectContainer, param3:BillboardAssetsReferenceHolder) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            this._billboardObjVo = param1;
            if(!_loc4_)
            {
               this._billboardContainer = param2;
               if(_loc5_ || Boolean(param2))
               {
                  this._assetReferences = param3;
                  if(_loc5_ || Boolean(param2))
                  {
                  }
                  §§goto(addr69);
               }
            }
         }
         this._mainAssetSource = this._assetReferences.mainAsset;
         if(!(_loc4_ && Boolean(this)))
         {
            this.determineBasementAsset();
         }
         addr69:
      }
      
      public function invalidateBasementViewManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.nullCheck("BasementViewManager, prepare before invalidate!");
            if(!_loc2_)
            {
               §§push(this._basementAssetAvailable);
               if(_loc3_ || _loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        this._isDirty = true;
                        if(_loc3_ || _loc3_)
                        {
                           §§push(param1);
                           if(_loc3_ || param1)
                           {
                              if(§§pop())
                              {
                                 if(!_loc2_)
                                 {
                                    §§push(this.mainAssetChanged);
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(this._billboardObjVo.isInBaseMode);
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc3_ || Boolean(this))
                              {
                              }
                           }
                           else
                           {
                              this.changeToBasementView();
                           }
                        }
                        addr120:
                     }
                     addr111:
                     this.changeBackToNormalView();
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr120);
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr111);
               }
               addr92:
            }
            this._mainAssetChanged = true;
            if(_loc3_)
            {
               this.determineBasementAsset();
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr92);
               }
               else
               {
                  §§goto(addr111);
               }
            }
            §§goto(addr120);
         }
      }
      
      private function determineBasementAsset() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._mainAssetSource is PreloadableDisplayObject);
            if(_loc1_ || _loc1_)
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     §§pop();
                     if(!_loc2_)
                     {
                        §§push((this._mainAssetSource as PreloadableDisplayObject).loadComplete);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     addr75:
                     §§push(checkLabel(this._mainAssetSource.presentation as MovieClip,"base_" + this._billboardObjVo.currentLevel));
                  }
                  §§push(!§§pop());
                  if(_loc1_)
                  {
                  }
               }
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     (this._mainAssetSource as PreloadableDisplayObject).addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handleSourcePreloadComplete);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        return;
                     }
                  }
                  else
                  {
                     addr175:
                     this.checkCurrentModeAfterChange();
                     if(_loc2_ && Boolean(this))
                     {
                        addr199:
                        this.checkStandardBasementAsset();
                        if(_loc2_)
                        {
                           addr211:
                           this.checkStandardBasementAsset();
                        }
                     }
                     addr203:
                  }
                  addr191:
                  §§goto(addr203);
               }
               else
               {
                  §§goto(addr75);
               }
            }
            if(§§pop())
            {
               if(_loc1_ || _loc2_)
               {
                  (this._mainAssetSource.presentation as MovieClip).gotoAndStop("base_" + this._billboardObjVo.currentLevel);
                  if(_loc1_ || _loc1_)
                  {
                  }
                  addr151:
                  this._basementAsset = this._mainAssetSource.presentation.getChildAt(1);
                  if(_loc1_ || _loc1_)
                  {
                     this._basementAssetAvailable = true;
                     if(_loc2_ && _loc1_)
                     {
                     }
                     §§goto(addr211);
                  }
                  §§goto(addr175);
               }
               §§goto(addr191);
            }
            else
            {
               this._basementAsset = this._assetReferences.basementAsset;
               if(!_loc2_)
               {
                  §§goto(addr211);
               }
            }
            addr213:
            return;
         }
         if(this._mainAssetSource.presentation.numChildren > 0)
         {
            if(_loc1_ || Boolean(this))
            {
               this._dimensionRect = this._mainAssetSource.presentation.getChildAt(1).getBounds(this._mainAssetSource.presentation);
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr211);
            }
            §§goto(addr151);
         }
         else
         {
            this._basementAsset = this._assetReferences.basementAsset;
            if(!_loc2_)
            {
               §§goto(addr199);
            }
         }
         §§goto(addr175);
      }
      
      private function checkCurrentModeAfterChange() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._mainAssetChanged);
            if(!(_loc1_ && _loc2_))
            {
               §§goto(addr70);
            }
            if(§§pop())
            {
               if(!(_loc1_ && Boolean(this)))
               {
                  addr68:
                  this.changeToBasementView();
               }
            }
            addr70:
            if(§§pop())
            {
               if(_loc2_)
               {
               }
               addr57:
               §§push(this._billboardObjVo.isInBaseMode);
            }
            return;
         }
         this._mainAssetChanged = false;
         if(!(_loc1_ && _loc1_))
         {
            §§goto(addr57);
         }
         §§goto(addr68);
      }
      
      private function get mainAssetChanged() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(this._currentNormalAsset != null)
            {
               if(_loc1_ || _loc1_)
               {
               }
               addr144:
               §§push(true);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr152);
               }
               else
               {
                  §§goto(addr154);
               }
            }
            else if(this._billboardContainer.currentImage)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  addr132:
                  this._currentNormalAsset = this._billboardContainer.currentImage;
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr144);
                  }
                  §§goto(addr154);
               }
            }
            addr153:
            addr154:
            return §§pop();
            §§push(false);
         }
         §§push(RandomUtilities.isEqual(this._billboardContainer.currentImage,this._currentNormalAsset));
         if(_loc1_)
         {
            §§push(!§§pop());
            if(_loc1_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc1_ || _loc2_)
                  {
                  }
                  §§goto(addr154);
               }
            }
            addr94:
            if(§§pop())
            {
               if(!(_loc2_ && _loc1_))
               {
                  §§push(true);
                  if(!_loc2_)
                  {
                     return §§pop();
                  }
               }
               else
               {
                  §§goto(addr132);
               }
               §§goto(addr152);
            }
            §§goto(addr153);
         }
         §§pop();
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(RandomUtilities.isEqual(this._billboardContainer.currentImage,this._currentBasememtAsset));
            if(_loc1_ || _loc1_)
            {
               §§push(!§§pop());
               if(_loc1_ || _loc2_)
               {
                  §§goto(addr94);
               }
            }
            addr152:
            return §§pop();
         }
         §§goto(addr153);
      }
      
      protected function checkStandardBasementAsset() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._basementAsset is PreloadableDisplayObject);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop())
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop();
                     if(_loc1_)
                     {
                        §§push((this._basementAsset as PreloadableDisplayObject).loadComplete);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr70);
                  }
                  §§push(!§§pop());
               }
            }
            if(§§pop())
            {
               if(!_loc2_)
               {
                  this._basementAsset.addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.onLoadComplete);
                  if(_loc1_)
                  {
                     §§goto(addr70);
                  }
                  else
                  {
                     addr89:
                     this._dimensionRect = this._basementAsset.presentation.getChildAt(1).getBounds(this._basementAsset.presentation);
                     if(_loc1_ || _loc2_)
                     {
                        this._basementAsset = this._basementAsset.presentation.getChildAt(1);
                        if(_loc1_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr70);
            }
            else
            {
               this._basementAsset.presentation.gotoAndStop(this.targetFrame);
               if(!_loc2_)
               {
                  §§goto(addr89);
               }
            }
            §§goto(addr128);
         }
         this.checkCurrentModeAfterChange();
         addr70:
         this._basementAssetAvailable = false;
         if(!(_loc1_ || _loc2_))
         {
            addr128:
            this._basementAssetAvailable = true;
            if(_loc1_)
            {
            }
         }
      }
      
      protected function get targetFrame() : String
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:* = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._billboardObjVo.configPlayfieldItemVo.tags;
         while(true)
         {
            if(!(§§hasnext(_loc3_,_loc2_)))
            {
               §§push("base_");
               if(_loc5_ || Boolean(_loc1_))
               {
                  §§push(this._billboardObjVo);
                  if(_loc5_)
                  {
                     §§push(§§pop() + §§pop().configPlayfieldItemVo.sizeX);
                     if(_loc4_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr251);
                  }
                  addr248:
                  addr251:
                  return §§pop();
                  §§push(§§pop() + §§pop().configPlayfieldItemVo.sizeY);
               }
               §§push(§§pop() + "_");
               if(_loc5_)
               {
                  §§goto(addr248);
                  §§push(this._billboardObjVo);
               }
               §§goto(addr251);
            }
            else
            {
               §§push(§§nextvalue(_loc2_,_loc3_));
               if(!(_loc4_ && _loc3_))
               {
                  _loc1_ = §§pop();
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     §§push(_loc1_);
                     if(_loc4_)
                     {
                     }
                     addr164:
                     if(§§pop() == ServerRestrictionConstants.FISHINGGROUND_WHITELIST)
                     {
                        if(_loc5_ || Boolean(this))
                        {
                           §§push("COAST_base_");
                           if(_loc5_ || _loc3_)
                           {
                              addr205:
                              §§push(this._billboardObjVo);
                              if(_loc5_ || Boolean(this))
                              {
                                 addr189:
                                 §§push(§§pop() + §§pop().configPlayfieldItemVo.sizeX);
                                 if(!_loc4_)
                                 {
                                    addr195:
                                    §§push(§§pop() + "_");
                                    if(_loc5_ || _loc3_)
                                    {
                                       addr203:
                                       §§push(this._billboardObjVo);
                                    }
                                 }
                                 break;
                              }
                              §§push(§§pop() + §§pop().configPlayfieldItemVo.sizeY);
                           }
                           break;
                        }
                     }
                     continue;
                  }
                  addr128:
                  §§push(_loc1_);
                  if(_loc5_ || Boolean(this))
                  {
                     §§push(ServerRestrictionConstants.COAST_WHITELIST);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(§§pop() == §§pop());
                        if(!_loc4_)
                        {
                           if(!§§pop())
                           {
                              if(_loc4_)
                              {
                              }
                           }
                           §§goto(addr164);
                        }
                        §§pop();
                        if(_loc4_ && _loc3_)
                        {
                           continue;
                        }
                        §§push(_loc1_);
                     }
                  }
                  §§goto(addr164);
               }
               §§push(ServerRestrictionConstants.SEA_WHITELIST);
               if(_loc5_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc4_ && _loc3_)
                     {
                        continue;
                     }
                     §§push("SEA_base_");
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§push(this._billboardObjVo);
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(§§pop() + §§pop().configPlayfieldItemVo.sizeX);
                           if(_loc5_ || Boolean(this))
                           {
                              §§push("_");
                              if(!_loc4_)
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc5_ || Boolean(this))
                                 {
                                 }
                                 §§goto(addr203);
                              }
                              §§goto(addr195);
                           }
                           break;
                        }
                     }
                     §§push(this._billboardObjVo);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(§§pop() + §§pop().configPlayfieldItemVo.sizeY);
                        if(!_loc4_)
                        {
                           return §§pop();
                        }
                     }
                     else
                     {
                        §§goto(addr189);
                     }
                     §§goto(addr195);
                  }
                  else
                  {
                     §§goto(addr128);
                  }
               }
               §§goto(addr164);
            }
         }
         return §§pop();
      }
      
      protected function onLoadComplete(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._basementAsset.removeEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.onLoadComplete);
            if(!_loc3_)
            {
               this.checkStandardBasementAsset();
            }
         }
      }
      
      private function handleSourcePreloadComplete(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            (this._assetReferences.mainAsset as PreloadableDisplayObject).removeEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handleSourcePreloadComplete);
            if(_loc3_)
            {
            }
            §§goto(addr30);
         }
         this.determineBasementAsset();
         addr30:
      }
      
      private function changeToBasementView() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._currentNormalAsset = this._billboardContainer.currentImage;
         }
         loop0:
         while(true)
         {
            §§push(this._billboardContainer);
            if(!(_loc1_ && _loc1_))
            {
               while(true)
               {
                  if(§§pop().numChildren <= 0)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        break;
                     }
                     §§goto(addr109);
                  }
                  §§push(this._billboardContainer);
                  if(_loc2_)
                  {
                     §§pop().removeChildAt(0);
                     if(_loc1_ && _loc1_)
                     {
                        break;
                     }
                     continue loop0;
                  }
               }
               this._currentBasememtAsset = RenderHelper.getRendered(this._basementAsset,this._dimensionRect);
               if(!_loc1_)
               {
                  §§push(this._billboardContainer);
                  if(_loc2_)
                  {
                     break;
                  }
                  §§goto(addr106);
               }
               addr99:
               this._inBasementView = true;
               if(_loc2_)
               {
                  addr106:
                  §§pop().invalidate();
                  if(_loc2_)
                  {
                     §§goto(addr109);
                  }
                  addr109:
                  this._isDirty = false;
                  return;
                  §§push(this._billboardContainer);
               }
               §§goto(addr109);
            }
            break;
         }
         §§pop().addChild(this._currentBasememtAsset);
         if(_loc2_ || _loc1_)
         {
            this._billboardObjVo.isInBaseMode = true;
            if(_loc2_)
            {
               §§goto(addr99);
            }
         }
         §§goto(addr109);
      }
      
      private function changeBackToNormalView() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         while(true)
         {
            §§push(this._billboardContainer);
            if(!(_loc1_ && Boolean(this)))
            {
               if(§§pop().numChildren <= 0)
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this._billboardContainer);
                     if(_loc2_ || _loc1_)
                     {
                     }
                     break;
                  }
                  addr69:
                  this._billboardObjVo.isInBaseMode = false;
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§goto(addr87);
                  }
                  §§push(this._billboardContainer);
                  break;
               }
               §§push(this._billboardContainer);
               if(!(_loc1_ && _loc1_))
               {
                  §§pop().removeChildAt(0);
                  if(_loc2_)
                  {
                     continue;
                  }
                  §§goto(addr87);
               }
               addr87:
               this._inBasementView = false;
               if(_loc1_ && Boolean(this))
               {
               }
               return;
               §§pop().addChild(this._currentNormalAsset);
               if(_loc2_)
               {
                  §§goto(addr69);
               }
               addr102:
               this._isDirty = false;
               §§goto(addr87);
            }
            break;
         }
         §§pop().invalidate();
         if(_loc2_)
         {
            §§goto(addr102);
         }
         §§goto(addr87);
      }
      
      private function nullCheck(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(this._billboardObjVo == null);
            if(_loc2_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || _loc3_)
                  {
                     §§pop();
                     if(_loc2_)
                     {
                     }
                     §§goto(addr69);
                  }
               }
            }
            §§goto(addr61);
         }
         addr61:
         if(§§pop())
         {
            if(_loc2_ || _loc3_)
            {
               addr69:
               throw new RamaCityError(param1);
            }
         }
         this._billboardContainer == null;
      }
   }
}

