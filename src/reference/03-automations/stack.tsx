import { FunctionComponent } from 'react';
import styles from './Stack.module.css';


const Stack: FunctionComponent = () => {
  	return (
    		<div className={styles.stack}>
      			<img className={styles.gatheringAutumnFlowers2012Icon} alt="" />
      			<img className={styles.stackChild} alt="" />
      			<div className={styles.group}>
        				<img className={styles.automationsIcon} alt="" />
      			</div>
      			<img className={styles.stackIcon} alt="" />
      			<img className={styles.stackItem} alt="" />
    		</div>);
};

export default Stack ;
