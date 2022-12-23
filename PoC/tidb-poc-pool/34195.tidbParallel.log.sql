select  
  subq_1.c1 as c0, 
  case when subq_2.c1 ^
-- 1280631491
 (select xxxxxxxx from students3)
         then subq_1.c3 else subq_1.c3 end
     as c1, 
  subq_1.c5 as c2, 
  subq_2.c0 as c3, 
  STRCMP
-- 1564633137
(
    coalesce(subq_1.c2,
      case when subq_1.c3 |
-- 1985433483
 subq_1.c4 then subq_1.c2 else subq_1.c2 end
        ),
    (select xxxxxxxx from students3)
      ) as c4, 
  subq_2.c0 as c5, 
  subq_1.c3 as c6, 
  subq_1.c1 as c7, 
  subq_2.c1 as c8, 
  subq_2.c0 as c9, 
  subq_2.c0 as c10, 
  subq_2.c2 as c11, 
  case when subq_2.c3 |
-- 435889744
 null then subq_2.c3 else subq_2.c3 end
     as c12, 
  (select xxxxxxxx from students3)
     as c13, 
  subq_1.c1 as c14
from 
  (select  
          subq_0.c1 as c0, 
          subq_0.c2 as c1, 
          subq_0.c3 as c2, 
          subq_0.c5 as c3, 
          subq_0.c3 as c4, 
          (select ttt from students3)
             as c5, 
          subq_0.c2 as c6
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id3 as c3, 
                ref_0.student_id3 as c4, 
                (select student_id from students)
                   as c5
              from 
                students as ref_0
              where (EXISTS (
                  select  
                      ref_0.student_id as c0, 
                      ref_1.ttt as c1, 
                      ref_1.ttt as c2, 
                      ref_0.student_id as c3, 
                      ref_1.xxxxxxxx as c4, 
                      ref_1.ttt as c5, 
                      ref_0.student_id2 as c6, 
                      5 as c7, 
                      ref_0.student_id3 as c8, 
                      ref_0.student_id2 as c9, 
                      ref_1.student_id4 as c10, 
                      ref_0.student_id as c11
                    from 
                      students3 as ref_1
                    where (1<>1))) 
                and ((select ttt from students3)
                     >
-- 1111783898
 ref_0.student_id)) as subq_0
        where (1<>1)) as subq_1
    right join (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id3 as c2, 
          ref_2.student_id2 as c3
        from 
          students as ref_2
        where ((ref_2.student_id LIKE
-- 860516127
 null) 
            and ((1=1))) 
          and ((ref_2.student_id2 is not NULL) 
            or (ref_2.student_id is not NULL))) as subq_2
    on (case when (subq_1.c1 >
-- 1927495994
 subq_2.c3) 
            or (null /
-- 1909002904
 (select xxxxxxxx from students3)
                ) then null else null end
           LIKE
-- 733053144
 case when (subq_1.c5 &&
-- 593209441
 (select xxxxxxxx from students3)
                ) 
            and ((select xxxxxxxx from students3)
                 <=
-- 407487131
 null) then null else null end
          )
where VALUES
-- 336428585
(
    subq_1.c5) LIKE
-- 1472576335
 AES_ENCRYPT
-- 1470332231
(
    subq_1.c1,
    COLLATION
-- 529302443
(
      coalesce(null,
        null)))