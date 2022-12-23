select  
  subq_1.c2 as c0, 
  subq_1.c0 as c1, 
  subq_2.c0 as c2, 
  subq_1.c3 as c3
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3
        from 
          (select  
                ref_0.student_id2 as c0
              from 
                students as ref_0
              where null *
-- 1228902165
 (select xxxxxxxx from students3)
                  ) as subq_0
        where case when null <>
-- 1531441588
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             <=
-- 961671582
 null) as subq_1
    left join (select  
          ref_1.ttt as c0
        from 
          students3 as ref_1
        where (ref_1.student_id4 <>
-- 763372247
 ref_1.ttt) 
          or ((ref_1.xxxxxxxx <>
-- 1914586839
 ref_1.ttt) 
            and (52 is not NULL))) as subq_2
    on (null LIKE
-- 1522597843
 subq_2.c0)
where TIMEDIFF
-- 173030673
(
    case when (select xxxxxxxx from students3)
           AND
-- 814191483
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
      ,
    28) >=
-- 2138246112
 UUID_TO_BIN
-- 600584720
(
    coalesce(SIGN
-- 1244309396
(
        (select xxxxxxxx from students3)
          ),
      VALUES
-- 1258169469
(
        subq_1.c2)),
    subq_1.c2)