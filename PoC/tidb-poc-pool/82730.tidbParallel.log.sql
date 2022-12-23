select  
  ref_0.student_id4 as c0, 
  subq_2.c1 as c1, 
  nullif((select xxxxxxxx from students3)
      ,
    subq_2.c0) as c2, 
  subq_1.c3 as c3
from 
  students3 as ref_0
        right join (select  
              ref_1.student_id3 as c0
            from 
              students as ref_1
            where (select xxxxxxxx from students3)
                 &
-- 827081697
 (select xxxxxxxx from students3)
                ) as subq_0
        on (ref_0.ttt MOD
-- 1031338553
 ref_0.ttt)
      left join (select  
            ref_2.student_id2 as c0, 
            (select student_id3 from students)
               as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id3 as c3
          from 
            students as ref_2
          where (null !=
-- 962672025
 null) 
            and ((ref_2.student_id2 is NULL) 
              or (null &&
-- 586946250
 ref_2.student_id))) as subq_1
      on (ref_0.student_id4 =
-- 1384011079
 null)
    inner join (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_8.ttt as c1, 
          coalesce(ref_6.ttt,
            ref_4.ttt) as c2, 
          case when ref_6.xxxxxxxx <=
-- 201974990
 ref_6.xxxxxxxx then ref_5.student_id2 else ref_5.student_id2 end
             as c3, 
          ref_4.xxxxxxxx as c4
        from 
          students3 as ref_3
              inner join students3 as ref_4
                inner join students as ref_5
                  inner join students3 as ref_6
                  on (((((1<>1)) 
                          or (ref_5.student_id3 is not NULL)) 
                        or (ref_6.ttt /
-- 1564682684
 ref_6.student_id4)) 
                      and (ref_6.student_id4 MOD
-- 998437372
 (select xxxxxxxx from students3)
                          ))
                on (ref_6.ttt ^
-- 1084258597
 ref_4.xxxxxxxx)
              on ((1<>1))
            left join students as ref_7
              inner join students3 as ref_8
              on (ref_8.xxxxxxxx ||
-- 214837886
 ref_8.student_id4)
            on (ref_4.student_id4 = ref_7.student_id )
        where ref_8.xxxxxxxx <>
-- 208218980
 ref_8.ttt) as subq_2
    on (subq_2.c1 ||
-- 1711345075
 subq_2.c2)
where ((ref_0.student_id4 &
-- 712413306
 VALUES
-- 13760477
(
        subq_1.c0)) 
    or ((subq_2.c2 <
-- 1166334445
 ref_0.student_id4) 
      and (nullif(subq_1.c1,
          subq_2.c3) AND
-- 2144167240
 subq_2.c0))) 
  and ((subq_2.c4 ||
-- 1183803056
 ref_0.xxxxxxxx) 
    or ((1<>1)))