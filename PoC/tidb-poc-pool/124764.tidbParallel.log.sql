select  
  (select ttt from students3)
     as c0, 
  subq_0.c5 as c1, 
  subq_2.c0 as c2, 
  case when (((1<>1)) 
        or (subq_0.c3 MOD
-- 1682613748
 subq_0.c8)) 
      and (subq_0.c9 <=
-- 642527007
 subq_1.c4) then subq_0.c7 else subq_0.c7 end
     as c3, 
  subq_1.c2 as c4, 
  subq_0.c0 as c5, 
  subq_2.c3 as c6, 
  subq_1.c1 as c7, 
  subq_0.c3 as c8, 
  case when ((subq_0.c5 %
-- 2115699927
 subq_2.c2) 
        and (subq_1.c2 is NULL)) 
      or ((subq_1.c0 is NULL) 
        and ((1<>1))) then subq_1.c0 else subq_1.c0 end
     as c9, 
  subq_0.c3 as c10, 
  subq_2.c0 as c11, 
  subq_0.c7 as c12, 
  subq_1.c4 as c13, 
  subq_2.c3 as c14, 
  case when subq_2.c3 <>
-- 580149776
 subq_0.c3 then subq_0.c5 else subq_0.c5 end
     as c15, 
  subq_2.c1 as c16, 
  subq_2.c1 as c17, 
  nullif(subq_1.c2,
    (select student_id4 from students3)
      ) as c18, 
  case when subq_0.c7 XOR
-- 236300691
 subq_0.c5 then subq_1.c0 else subq_1.c0 end
     as c19, 
  IFNULL
-- 1892119326
(
    subq_1.c0,
    subq_0.c2) as c20, 
  subq_0.c0 as c21, 
  subq_0.c0 as c22, 
  (select student_id4 from students3)
     as c23, 
  MAKEDATE
-- 1286701200
(
    case when subq_2.c0 <
-- 1870725893
 subq_2.c0 then subq_1.c1 else subq_1.c1 end
      ,
    subq_0.c3) as c24, 
  subq_2.c0 as c25, 
  subq_2.c3 as c26, 
  case when subq_0.c5 is not NULL then subq_1.c1 else subq_1.c1 end
     as c27, 
  subq_0.c1 as c28, 
  coalesce(subq_2.c3,
    subq_0.c6) as c29, 
  subq_0.c3 as c30, 
  subq_2.c1 as c31
from 
  (select  
            (select ttt from students3)
               as c0, 
            ref_2.student_id4 as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_2.ttt as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_2.student_id4 as c6, 
            ref_0.ttt as c7, 
            ref_1.student_id4 as c8, 
            ref_0.ttt as c9, 
            ref_1.ttt as c10
          from 
            students3 as ref_0
                left join students3 as ref_1
                on (ref_1.xxxxxxxx is NULL)
              inner join students3 as ref_2
              on ((1<>1))
          where (select ttt from students3)
               !=
-- 2003086469
 ref_1.xxxxxxxx) as subq_0
      left join (select  
            ref_3.student_id as c0, 
            ref_3.student_id as c1, 
            (select student_id from students)
               as c2, 
            ref_3.student_id as c3, 
            ref_3.student_id as c4
          from 
            students as ref_3
          where EXISTS (
            select  
                ref_3.student_id3 as c0, 
                ref_4.xxxxxxxx as c1, 
                ref_4.student_id4 as c2
              from 
                students3 as ref_4
              where ref_4.xxxxxxxx =
-- 2058375451
 ref_4.ttt)) as subq_1
      on (subq_1.c2 >=
-- 1697538877
 subq_0.c9)
    right join (select  
          ref_7.student_id as c0, 
          ref_5.student_id3 as c1, 
          ref_7.student_id as c2, 
          ref_7.student_id3 as c3
        from 
          students as ref_5
                inner join students3 as ref_6
                on (ref_5.student_id %
-- 1341300260
 ref_6.ttt)
              inner join students as ref_7
              on (ref_6.student_id4 = ref_7.student_id )
            inner join students3 as ref_8
              left join students3 as ref_9
              on (((ref_9.student_id4 OR
-- 1711670882
 (select ttt from students3)
                        ) 
                    and ((1=1))) 
                  or (61 is NULL))
            on ((1<>1))
        where (((((ref_5.student_id3 &
-- 807869899
 ref_5.student_id) 
                  and (ref_9.xxxxxxxx |
-- 212923201
 ref_6.ttt)) 
                and (ref_8.student_id4 /
-- 629248671
 ref_6.student_id4)) 
              and ((ref_9.xxxxxxxx >
-- 1597229291
 ref_8.ttt) 
                or (ref_9.ttt =
-- 1299302580
 ref_8.xxxxxxxx))) 
            or (ref_9.xxxxxxxx !=
-- 299872531
 ref_6.student_id4)) 
          and (ref_7.student_id3 is NULL)) as subq_2
    on (((subq_1.c1 AND
-- 795959058
 subq_2.c3) 
          or ((subq_1.c4 =
-- 2110122439
 null) 
            or ((69 &&
-- 376358898
 subq_2.c3) 
              or (subq_1.c4 /
-- 629248671
 subq_1.c3)))) 
        and (subq_0.c0 &
-- 1133126168
 subq_0.c5))
where VALUES
-- 383986452
(
    subq_0.c8) OR
-- 1287483036
 subq_2.c0