select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  subq_0.c1 as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  SUBDATE
-- 869940457
(
    subq_0.c1,
    case when nullif((select ttt from students3)
            ,
          (select ttt from students3)
            ) LIKE
-- 777720504
 subq_0.c1 then coalesce(case when null ||
-- 431530126
 subq_0.c1 then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        null) else coalesce(case when null ||
-- 431530126
 subq_0.c1 then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        null) end
      ) as c9, 
  subq_0.c1 as c10, 
  (select student_id2 from students)
     as c11, 
  subq_0.c0 as c12, 
  MICROSECOND
-- 692842292
(
    case when subq_0.c1 MOD
-- 2016764524
 null then subq_0.c1 else subq_0.c1 end
      ) as c13, 
  subq_0.c0 as c14, 
  subq_0.c0 as c15, 
  subq_0.c1 as c16
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_7.student_id4 as c1
      from 
        students3 as ref_0
            left join students as ref_1
                inner join students3 as ref_2
                on (ref_2.ttt is not NULL)
              left join students3 as ref_3
              on (EXISTS (
                  select  
                      ref_2.ttt as c0
                    from 
                      students as ref_4
                    where ((1<>1)) 
                      and (EXISTS (
                        select  
                            ref_5.student_id2 as c0, 
                            ref_5.student_id2 as c1, 
                            ref_3.ttt as c2, 
                            ref_5.student_id3 as c3, 
                            ref_4.student_id2 as c4, 
                            100 as c5
                          from 
                            students as ref_5
                          where ((ref_3.xxxxxxxx |
-- 74552805
 ref_2.xxxxxxxx) 
                              and (((ref_2.student_id4 AND
-- 1144278050
 ref_5.student_id) 
                                  and (ref_2.xxxxxxxx LIKE
-- 1780172261
 ref_2.xxxxxxxx)) 
                                and ((select student_id from students)
                                     *
-- 150122846
 ref_3.ttt))) 
                            or ((1=1))))))
            on ((ref_3.xxxxxxxx AND
-- 1387036159
 (select xxxxxxxx from students3)
                    ) 
                and ((ref_1.student_id is not NULL) 
                  or ((1=1))))
          inner join students as ref_6
            right join students3 as ref_7
            on (ref_7.xxxxxxxx XOR
-- 1204275569
 ref_6.student_id2)
          on (ref_3.xxxxxxxx AND
-- 559301039
 ref_3.ttt)
      where ref_7.student_id4 ||
-- 1941727088
 ref_1.student_id2) as subq_0
where ((JSON_OBJECT
-- 2047140186
(
        subq_0.c1,
        subq_0.c1) MOD
-- 847228023
 nullif(case when EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_8.xxxxxxxx as c1, 
                subq_0.c1 as c2, 
                ref_8.xxxxxxxx as c3, 
                (select student_id from students)
                   as c4, 
                ref_8.xxxxxxxx as c5, 
                ref_8.xxxxxxxx as c6
              from 
                students3 as ref_8
              where ref_8.ttt =
-- 697517721
 subq_0.c1) then null else null end
          ,
        case when (select ttt from students3)
               |
-- 2032894977
 (select ttt from students3)
               then EXP
-- 1781485213
(
            subq_0.c1) else EXP
-- 1781485213
(
            subq_0.c1) end
          )) 
    and (coalesce(VALUES
-- 1424415507
(
          subq_0.c0),
        case when subq_0.c0 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
          ) MOD
-- 1586903190
 subq_0.c1)) 
  and (subq_0.c1 AND
-- 1144278050
 subq_0.c1)